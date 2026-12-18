#include "ObdDecode.h"

#include <cctype>
#include <cmath>
#include <cstdio>
#include <cstdlib>

namespace lb {

namespace {

bool startsWith(const std::string& s, const char* p) { return s.rfind(p, 0) == 0; }

int hexNibble(char c) {
    if (c >= '0' && c <= '9') return c - '0';
    if (c >= 'A' && c <= 'F') return c - 'A' + 10;
    if (c >= 'a' && c <= 'f') return c - 'a' + 10;
    return -1;
}

std::string hexByte(uint8_t v) {
    char buf[3];
    std::snprintf(buf, sizeof buf, "%02X", v);
    return buf;
}

int32_t roundToInt(double v) { return static_cast<int32_t>(std::lround(v)); }

}  // namespace

bool hexToBytes(const std::string& hex, std::vector<uint8_t>& out) {
    out.clear();
    if (hex.size() % 2 != 0) return false;
    for (size_t i = 0; i < hex.size(); i += 2) {
        int hi = hexNibble(hex[i]);
        int lo = hexNibble(hex[i + 1]);
        if (hi < 0 || lo < 0) return false;
        out.push_back(static_cast<uint8_t>(hi * 16 + lo));
    }
    return true;
}

std::vector<std::string> responseLines(const std::string& raw) {
    std::vector<std::string> lines;
    std::string cur;
    auto flush = [&]() {
        if (cur.empty()) return;
        if (startsWith(cur, "SEARCHING")) {
            cur.clear();
            return;
        }
        if (startsWith(cur, "BUSINIT") && cur.find("ERROR") == std::string::npos) {
            cur.clear();
            return;
        }
        lines.push_back(cur);
        cur.clear();
    };
    for (char c : raw) {
        if (c == '\r' || c == '\n') {
            flush();
        } else if (c == ' ' || c == '>' || c == '\t' || c == '\0') {
            continue;
        } else {
            cur.push_back(static_cast<char>(std::toupper(static_cast<unsigned char>(c))));
        }
    }
    flush();
    return lines;
}

ElmResult classify(const std::string& raw) {
    auto lines = responseLines(raw);
    if (lines.empty()) return ElmResult::Timeout;
    for (const auto& l : lines) {
        if (l == "NODATA") return ElmResult::NoData;
        if (startsWith(l, "UNABLETOCONNECT")) return ElmResult::Unable;
        if (l == "?" || l == "ERROR" || startsWith(l, "CANERROR") || startsWith(l, "BUSERROR") ||
            l == "STOPPED" || startsWith(l, "BUSINIT") || startsWith(l, "FBERROR") || startsWith(l, "DATAERROR"))
            return ElmResult::Error;
    }
    if (startsWith(lines.front(), "7F")) return ElmResult::Negative;
    return ElmResult::Ok;
}

bool parseServiceResponse(const std::string& raw, uint8_t mode, uint8_t pid, std::vector<uint8_t>& data,
                          uint8_t /*prefixBytes*/) {
    const std::string prefix = hexByte(static_cast<uint8_t>(mode + 0x40)) + hexByte(pid);
    for (const auto& line : responseLines(raw)) {
        if (!startsWith(line, prefix.c_str())) continue;
        if (hexToBytes(line.substr(prefix.size()), data)) return true;
    }
    data.clear();
    return false;
}

std::optional<int32_t> decodeSignal(uint16_t id, const std::vector<uint8_t>& d) {
    auto need = [&](size_t n) { return d.size() >= n; };
    const double A = d.empty() ? 0 : d[0];
    const double B = d.size() > 1 ? d[1] : 0;
    switch (id) {
        case sig::RPM:
            if (!need(2)) return std::nullopt;
            return roundToInt((256 * A + B) / 4.0);
        case sig::SPEED_KMH:
        case sig::MAP_KPA:
        case sig::BARO_KPA:
        case sig::FUEL_SYS_STATUS:
            if (!need(1)) return std::nullopt;
            return static_cast<int32_t>(A);
        case sig::COOLANT_C:
        case sig::IAT_C:
            if (!need(1)) return std::nullopt;
            return static_cast<int32_t>(A) - 40;
        case sig::LOAD_PCT:
        case sig::THROTTLE_PCT:
        case sig::FUEL_LEVEL_PCT:
            if (!need(1)) return std::nullopt;
            return roundToInt(A * 100.0 / 255.0);
        case sig::MAF_GPS:
        case sig::RUN_TIME_S:
        case sig::DIST_SINCE_CLEAR_KM:
            if (!need(2)) return std::nullopt;
            return static_cast<int32_t>(256 * A + B);
        case sig::STFT_B1_PCT:
        case sig::LTFT_B1_PCT:
            if (!need(1)) return std::nullopt;
            return roundToInt((A - 128.0) * 1000.0 / 128.0);
        case sig::TIMING_DEG:
            if (!need(1)) return std::nullopt;
            return static_cast<int32_t>(A) * 5 - 640;
        case sig::O2_B1S1_V:
        case sig::O2_B1S2_V:
            if (!need(1)) return std::nullopt;
            return static_cast<int32_t>(A) * 5;
        case sig::MIL_ON:
            if (!need(1)) return std::nullopt;
            return (static_cast<int32_t>(A) >> 7) & 1;
        case sig::DTC_COUNT:
            if (!need(1)) return std::nullopt;
            return static_cast<int32_t>(A) & 0x7F;
        default:
            return std::nullopt;
    }
}

std::optional<int32_t> parseBattery(const std::string& raw) {
    for (const auto& line : responseLines(raw)) {
        if (line.empty() || line.back() != 'V') continue;
        const std::string num = line.substr(0, line.size() - 1);
        char* end = nullptr;
        double v = std::strtod(num.c_str(), &end);
        if (end == num.c_str() || *end != '\0' || v <= 0 || v > 40) continue;
        return roundToInt(v * 100.0);
    }
    return std::nullopt;
}

bool parseSupported(const std::string& raw, uint8_t base, bool supported[256]) {
    std::vector<uint8_t> d;
    if (!parseServiceResponse(raw, 0x01, base, d) || d.size() < 4) return false;
    for (int i = 0; i < 32; ++i) {
        if ((d[i / 8] >> (7 - i % 8)) & 1) supported[base + i + 1] = true;
    }
    return true;
}

std::string dtcToString(uint8_t a, uint8_t b) {
    static const char kLetters[] = {'P', 'C', 'B', 'U'};
    char buf[6];
    std::snprintf(buf, sizeof buf, "%c%d%X%02X", kLetters[a >> 6], (a >> 4) & 0x3, a & 0xF, b);
    return buf;
}

std::vector<std::string> parseDtcs(const std::string& raw, uint8_t protocol, uint8_t mode) {
    std::vector<std::string> codes;
    if (classify(raw) != ElmResult::Ok) return codes;
    const std::string prefix = hexByte(static_cast<uint8_t>(mode + 0x40));
    const bool can = protocol >= 6 && protocol <= 9;
    auto lines = responseLines(raw);

    std::vector<std::vector<uint8_t>> frames;
    bool multiline = false;
    for (const auto& l : lines) {
        if (l.size() > 2 && l[1] == ':') multiline = true;
    }
    if (can && multiline) {
        std::string joined;
        for (const auto& l : lines) {
            auto colon = l.find(':');
            if (colon == std::string::npos) continue;  // la primera línea es el número de bytes
            joined += l.substr(colon + 1);
        }
        std::vector<uint8_t> d;
        if (hexToBytes(joined, d)) frames.push_back(d);
    } else {
        for (const auto& l : lines) {
            std::vector<uint8_t> d;
            if (startsWith(l, prefix.c_str()) && hexToBytes(l, d)) frames.push_back(d);
        }
    }

    for (const auto& f : frames) {
        if (f.empty() || f[0] != static_cast<uint8_t>(mode + 0x40)) continue;
        size_t start = can ? 2 : 1;  // CAN: modo + contador; K-line: modo
        for (size_t i = start; i + 1 < f.size(); i += 2) {
            if (f[i] == 0 && f[i + 1] == 0) continue;
            std::string code = dtcToString(f[i], f[i + 1]);
            bool dup = false;
            for (const auto& c : codes) dup = dup || c == code;
            if (!dup) codes.push_back(code);
        }
    }
    return codes;
}

}  // namespace lb
