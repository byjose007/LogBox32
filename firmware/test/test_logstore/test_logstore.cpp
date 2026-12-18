#include <unity.h>

#include <unistd.h>

#include <cstdlib>
#include <string>

#include "LogStore.h"

using namespace lb;

static std::string dir;

void setUp() {
    char tmpl[] = "/tmp/lbXXXXXX";
    dir = mkdtemp(tmpl);
}
void tearDown() { std::system(("rm -rf " + dir).c_str()); }

static std::vector<uint8_t> payload(uint32_t seq, size_t n = 100) {
    std::vector<uint8_t> p(n, static_cast<uint8_t>(seq));
    return p;
}

void test_append_fetch_ack() {
    LogStore ls(dir, 64 * 1024, 16 * 1024, 4096);
    TEST_ASSERT_TRUE(ls.begin());
    uint32_t seq = 0;
    for (int i = 0; i < 100; ++i) {
        ++seq;
        auto p = payload(seq);
        if (i % 10 == 0) {
            ls.append(LogKind::Event, seq, p.data(), 40);
        } else {
            ls.append(LogKind::Frame, seq, p.data(), static_cast<uint16_t>(p.size()));
        }
    }
    ls.flush();
    std::vector<uint32_t> seen;
    ls.forEach(0, [&](LogKind, uint32_t s, const uint8_t* d, uint16_t) {
        TEST_ASSERT_EQUAL_UINT8(static_cast<uint8_t>(s), d[0]);
        seen.push_back(s);
        return true;
    });
    TEST_ASSERT_EQUAL(100, seen.size());
    TEST_ASSERT_EQUAL_UINT32(1, seen[0]);  // eventos primero
    // Reabrir reconstruye el índice.
    LogStore again(dir, 64 * 1024, 16 * 1024, 4096);
    TEST_ASSERT_TRUE(again.begin());
    TEST_ASSERT_EQUAL_UINT32(100, again.maxSeq());
    size_t after = again.forEach(50, [](LogKind, uint32_t s, const uint8_t*, uint16_t) { return s > 50; });
    TEST_ASSERT_EQUAL(50, after);
    again.ack(100);
    TEST_ASSERT_EQUAL(0, again.segmentCount());
}

void test_budget_keeps_events() {
    LogStore ls(dir, 8 * 1024, 16 * 1024, 2048);
    ls.begin();
    auto p = payload(1);
    for (uint32_t s = 1; s <= 400; ++s) {
        if (s == 5) ls.append(LogKind::Event, s, p.data(), 30);
        else ls.append(LogKind::Frame, s, p.data(), 100);
    }
    ls.flush();
    TEST_ASSERT_TRUE(ls.bytesUsed() <= 8 * 1024 + 2048 + 100);
    bool eventKept = false;
    uint32_t firstFrame = 0;
    ls.forEach(0, [&](LogKind k, uint32_t s, const uint8_t*, uint16_t) {
        if (k == LogKind::Event && s == 5) eventKept = true;
        if (k == LogKind::Frame && firstFrame == 0) firstFrame = s;
        return true;
    });
    TEST_ASSERT_TRUE(eventKept);
    TEST_ASSERT_TRUE(firstFrame > 100);  // se descartaron las muestras más antiguas
}

int main() {
    UNITY_BEGIN();
    RUN_TEST(test_append_fetch_ack);
    RUN_TEST(test_budget_keeps_events);
    return UNITY_END();
}
