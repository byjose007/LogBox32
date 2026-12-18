#include "LogStore.h"

#include <dirent.h>
#include <sys/stat.h>

#include <algorithm>
#include <cstdio>
#include <cstring>

namespace lb {

namespace {

constexpr size_t kHeader = 6;  // seq u32 LE + len u16 LE
constexpr size_t kMaxRecord = 512;
constexpr size_t kFlushBytes = 2048;

void putHeader(uint8_t* h, uint32_t seq, uint16_t len) {
    h[0] = seq & 0xFF;
    h[1] = (seq >> 8) & 0xFF;
    h[2] = (seq >> 16) & 0xFF;
    h[3] = (seq >> 24) & 0xFF;
    h[4] = len & 0xFF;
    h[5] = (len >> 8) & 0xFF;
}

void getHeader(const uint8_t* h, uint32_t& seq, uint16_t& len) {
    seq = static_cast<uint32_t>(h[0]) | (static_cast<uint32_t>(h[1]) << 8) | (static_cast<uint32_t>(h[2]) << 16) |
          (static_cast<uint32_t>(h[3]) << 24);
    len = static_cast<uint16_t>(h[4] | (h[5] << 8));
}

}  // namespace

LogStore::LogStore(std::string dir, size_t frameBudget, size_t eventBudget, size_t segmentBytes)
    : dir_(std::move(dir)), frameBudget_(frameBudget), eventBudget_(eventBudget), segBytes_(segmentBytes) {}

std::string LogStore::path(const Segment& s) const {
    char name[24];
    std::snprintf(name, sizeof name, "/%c%06u.bin", s.kind == LogKind::Frame ? 'f' : 'e', static_cast<unsigned>(s.index));
    return dir_ + name;
}

bool LogStore::begin() {
    segs_.clear();
    pending_.clear();
    ::mkdir(dir_.c_str(), 0755);
    DIR* d = ::opendir(dir_.c_str());
    if (!d) return false;
    while (dirent* e = ::readdir(d)) {
        char k = 0;
        unsigned idx = 0;
        if (std::sscanf(e->d_name, "%c%6u.bin", &k, &idx) != 2 || (k != 'f' && k != 'e')) continue;
        Segment s{k == 'f' ? LogKind::Frame : LogKind::Event, idx, UINT32_MAX, 0, 0};
        FILE* f = std::fopen(path(s).c_str(), "rb");
        if (!f) continue;
        uint8_t h[kHeader];
        while (std::fread(h, 1, kHeader, f) == kHeader) {
            uint32_t seq;
            uint16_t len;
            getHeader(h, seq, len);
            if (len > kMaxRecord || std::fseek(f, len, SEEK_CUR) != 0) break;
            s.minSeq = std::min(s.minSeq, seq);
            s.maxSeq = std::max(s.maxSeq, seq);
            s.bytes += kHeader + len;
        }
        std::fclose(f);
        if (s.bytes == 0) {
            std::remove(path(s).c_str());
            continue;
        }
        segs_.push_back(s);
        nextIndex_ = std::max(nextIndex_, idx + 1);
    }
    ::closedir(d);
    std::sort(segs_.begin(), segs_.end(), [](const Segment& a, const Segment& b) { return a.index < b.index; });
    return true;
}

LogStore::Segment* LogStore::openSegment(LogKind kind, size_t need) {
    for (auto it = segs_.rbegin(); it != segs_.rend(); ++it) {
        if (it->kind != kind) continue;
        if (it->bytes + need <= segBytes_) return &*it;
        break;
    }
    segs_.push_back(Segment{kind, nextIndex_++, UINT32_MAX, 0, 0});
    return &segs_.back();
}

bool LogStore::writeRecord(LogKind kind, uint32_t seq, const uint8_t* data, uint16_t len) {
    if (len > kMaxRecord) return false;
    Segment* s = openSegment(kind, kHeader + len);
    FILE* f = std::fopen(path(*s).c_str(), "ab");
    if (!f) return false;
    uint8_t h[kHeader];
    putHeader(h, seq, len);
    bool ok = std::fwrite(h, 1, kHeader, f) == kHeader && std::fwrite(data, 1, len, f) == len;
    std::fclose(f);
    if (!ok) return false;
    s->minSeq = std::min(s->minSeq, seq);
    s->maxSeq = std::max(s->maxSeq, seq);
    s->bytes += kHeader + len;
    enforceBudget(kind);
    return true;
}

void LogStore::enforceBudget(LogKind kind) {
    const size_t budget = kind == LogKind::Frame ? frameBudget_ : eventBudget_;
    auto used = [&]() {
        size_t b = 0;
        for (const auto& s : segs_) b += s.kind == kind ? s.bytes : 0;
        return b;
    };
    while (used() > budget) {
        auto it = std::find_if(segs_.begin(), segs_.end(), [&](const Segment& s) { return s.kind == kind; });
        // Nunca se borra el único segmento (el que está en uso).
        size_t count = std::count_if(segs_.begin(), segs_.end(), [&](const Segment& s) { return s.kind == kind; });
        if (it == segs_.end() || count <= 1) break;
        std::remove(path(*it).c_str());
        segs_.erase(it);
    }
}

bool LogStore::append(LogKind kind, uint32_t seq, const uint8_t* data, uint16_t len) {
    if (len > kMaxRecord) return false;
    if (kind == LogKind::Event) return writeRecord(kind, seq, data, len);
    uint8_t h[kHeader];
    putHeader(h, seq, len);
    pending_.insert(pending_.end(), h, h + kHeader);
    pending_.insert(pending_.end(), data, data + len);
    if (pending_.size() >= kFlushBytes) return flush();
    return true;
}

bool LogStore::flush() {
    bool ok = true;
    size_t p = 0;
    while (p + kHeader <= pending_.size()) {
        uint32_t seq;
        uint16_t len;
        getHeader(&pending_[p], seq, len);
        ok = writeRecord(LogKind::Frame, seq, &pending_[p + kHeader], len) && ok;
        p += kHeader + len;
    }
    pending_.clear();
    return ok;
}

size_t LogStore::forEach(uint32_t fromSeq,
                         const std::function<bool(LogKind, uint32_t, const uint8_t*, uint16_t)>& cb) const {
    size_t n = 0;
    uint8_t buf[kMaxRecord];
    for (LogKind kind : {LogKind::Event, LogKind::Frame}) {
        for (const auto& s : segs_) {
            if (s.kind != kind || s.maxSeq <= fromSeq) continue;
            FILE* f = std::fopen(path(s).c_str(), "rb");
            if (!f) continue;
            uint8_t h[kHeader];
            while (std::fread(h, 1, kHeader, f) == kHeader) {
                uint32_t seq;
                uint16_t len;
                getHeader(h, seq, len);
                if (len > kMaxRecord || std::fread(buf, 1, len, f) != len) break;
                if (seq <= fromSeq) continue;
                ++n;
                if (!cb(kind, seq, buf, len)) {
                    std::fclose(f);
                    return n;
                }
            }
            std::fclose(f);
        }
    }
    return n;
}

void LogStore::ack(uint32_t ackSeq) {
    for (auto it = segs_.begin(); it != segs_.end();) {
        if (it->maxSeq <= ackSeq) {
            std::remove(path(*it).c_str());
            it = segs_.erase(it);
        } else {
            ++it;
        }
    }
}

size_t LogStore::bytesUsed() const {
    size_t b = 0;
    for (const auto& s : segs_) b += s.bytes;
    return b;
}

uint32_t LogStore::maxSeq() const {
    uint32_t m = 0;
    for (const auto& s : segs_) m = std::max(m, s.maxSeq);
    return m;
}

void LogStore::clear() {
    for (const auto& s : segs_) std::remove(path(s).c_str());
    segs_.clear();
    pending_.clear();
}

}  // namespace lb
