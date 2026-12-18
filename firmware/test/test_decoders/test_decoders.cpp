#include <unity.h>

#include "../vectors.h"
#include "FakeElm.h"
#include "ObdDecode.h"

using namespace lb;

void setUp() {}
void tearDown() {}

static uint16_t idForKey(const char* key) {
    for (const auto& s : kSignals) {
        if (std::string(s.key) == key) return s.id;
    }
    return 0;
}

void test_pid_vectors() {
    JsonDocument doc = loadVectors("decoders/pids.json");
    JsonArray cases = doc["cases"].as<JsonArray>();
    TEST_ASSERT_TRUE(cases.size() > 20);
    for (JsonObject c : cases) {
        const char* key = c["signal"];
        unsigned pid = 0;
        std::sscanf(c["pid"].as<const char*>(), "%x", &pid);
        std::string resp = c["response"].as<std::string>();
        std::optional<int32_t> got;
        std::vector<uint8_t> data;
        if (classify(resp) == ElmResult::Ok && parseServiceResponse(resp, 0x01, static_cast<uint8_t>(pid), data))
            got = decodeSignal(idForKey(key), data);
        char msg[96];
        std::snprintf(msg, sizeof msg, "%s %s", key, resp.c_str());
        if (c["raw"].isNull()) {
            TEST_ASSERT_FALSE_MESSAGE(got.has_value(), msg);
        } else {
            TEST_ASSERT_TRUE_MESSAGE(got.has_value(), msg);
            TEST_ASSERT_EQUAL_INT32_MESSAGE(c["raw"].as<int32_t>(), *got, msg);
        }
    }
}

void test_battery_vectors() {
    JsonDocument doc = loadVectors("decoders/pids.json");
    for (JsonObject c : doc["battery"].as<JsonArray>()) {
        auto got = parseBattery(c["response"].as<std::string>());
        if (c["raw"].isNull()) {
            TEST_ASSERT_FALSE(got.has_value());
        } else {
            TEST_ASSERT_TRUE(got.has_value());
            TEST_ASSERT_EQUAL_INT32(c["raw"].as<int32_t>(), *got);
        }
    }
}

void test_supported_vectors() {
    JsonDocument doc = loadVectors("decoders/pids.json");
    for (JsonObject c : doc["supported"].as<JsonArray>()) {
        bool sup[256] = {};
        parseSupported(c["response"].as<std::string>(), c["base"].as<uint8_t>(), sup);
        std::string got, want;
        for (int i = 0; i < 256; ++i) {
            if (sup[i]) {
                char b[4];
                std::snprintf(b, sizeof b, "%02X,", i);
                got += b;
            }
        }
        for (JsonVariant p : c["pids"].as<JsonArray>()) want += p.as<std::string>() + ",";
        TEST_ASSERT_EQUAL_STRING(want.c_str(), got.c_str());
    }
}

void test_dtc_vectors() {
    JsonDocument doc = loadVectors("decoders/dtc.json");
    for (JsonObject c : doc["cases"].as<JsonArray>()) {
        unsigned mode = 0;
        std::sscanf(c["mode"].as<const char*>(), "%x", &mode);
        auto codes = parseDtcs(c["response"].as<std::string>(), c["protocol"].as<uint8_t>(), static_cast<uint8_t>(mode));
        std::string got, want;
        for (const auto& s : codes) got += s + ",";
        for (JsonVariant p : c["codes"].as<JsonArray>()) want += p.as<std::string>() + ",";
        TEST_ASSERT_EQUAL_STRING_MESSAGE(want.c_str(), got.c_str(), c["response"].as<const char*>());
    }
}

void test_whitelist() {
    for (const char* ok : {"ATZ", "ATE0", "ATSP0", "ATSP3", "ATRV", "ATDPN", "010C", "03", "07", "04", "020200", "0902"}) {
        TEST_ASSERT_TRUE_MESSAGE(isCommandAllowed(ok), ok);
    }
    for (const char* bad : {"ATMA", "ATPP", "ATSH7E0", "2E0101", "10", "3E00", "05", "06", "08", "0A", "27", "ATWS", "ATCRA"}) {
        TEST_ASSERT_FALSE_MESSAGE(isCommandAllowed(bad), bad);
    }
}

void test_client_against_fake_elm() {
    FakeClock clock;
    FakeElm elm(clock, SimScenario::LeanP0171);
    ObdClient obd(elm, clock);
    TEST_ASSERT_TRUE(obd.init(0));
    TEST_ASSERT_EQUAL_STRING("ELM327V1.5", obd.elmVersion().c_str());
    bool sup[256];
    TEST_ASSERT_TRUE(obd.detect(sup));
    TEST_ASSERT_EQUAL_UINT8(3, obd.protocol());
    TEST_ASSERT_TRUE(sup[0x0C]);
    TEST_ASSERT_TRUE(sup[0x31]);
    TEST_ASSERT_FALSE(sup[0x0B]);
    std::vector<uint8_t> d;
    TEST_ASSERT_EQUAL(ElmResult::Ok, obd.readPid(0x0C, d));
    auto rpm = decodeSignal(sig::RPM, d);
    TEST_ASSERT_TRUE(rpm.has_value());
    TEST_ASSERT_INT_WITHIN(400, 2600, *rpm);
    std::vector<std::string> codes;
    TEST_ASSERT_EQUAL(ElmResult::Ok, obd.readDtcs(0x03, codes));
    TEST_ASSERT_EQUAL(1, codes.size());
    TEST_ASSERT_EQUAL_STRING("P0171", codes[0].c_str());
    TEST_ASSERT_EQUAL(ElmResult::Ok, obd.readFreeze(0x05, d));
    TEST_ASSERT_EQUAL_INT32(88, *decodeSignal(sig::COOLANT_C, d));
    TEST_ASSERT_EQUAL(ElmResult::Ok, obd.clearDtcs());
    TEST_ASSERT_EQUAL(ElmResult::Ok, obd.readDtcs(0x03, codes));
    TEST_ASSERT_EQUAL(0, codes.size());
    auto bat = obd.readBattery();
    TEST_ASSERT_TRUE(bat.has_value());
    // Todo lo que se envió al ELM está en la lista blanca.
    for (const auto& c : elm.history()) TEST_ASSERT_TRUE_MESSAGE(isCommandAllowed(c), c.c_str());
}

void test_ignition_off() {
    FakeClock clock;
    FakeElm elm(clock, SimScenario::IgnitionOff);
    ObdClient obd(elm, clock);
    TEST_ASSERT_TRUE(obd.init(0));
    bool sup[256];
    TEST_ASSERT_FALSE(obd.detect(sup));
    TEST_ASSERT_TRUE(obd.readBattery().has_value());
}

/// ELM327 simulado para la detección en K-line: responde según el protocolo seleccionado y
/// tarda `autoSearchMs` en la búsqueda automática.
class KlineElm : public ElmTransport {
public:
    KlineElm(FakeClock& c, bool autoWorks, uint32_t autoSearchMs) : clock_(c), autoWorks_(autoWorks), autoMs_(autoSearchMs) {}
    bool connected() override { return true; }
    void write(const std::string& s) override {
        std::string cmd = s.substr(0, s.size() - 1);
        sent.push_back(cmd);
        std::string r;
        if (cmd.rfind("ATSP", 0) == 0) {
            proto_ = cmd[4] - '0';
            r = "OK";
        } else if (cmd == "ATZ") {
            r = "ELM327 v2.1";
        } else if (cmd == "ATDPN") {
            r = proto_ == 0 ? "A3" : std::string(1, static_cast<char>('0' + proto_));
        } else if (cmd == "0100") {
            if (proto_ == 3 || (proto_ == 0 && autoWorks_)) {
                readyAt_ = clock_.now + (proto_ == 0 ? autoMs_ : 3000);
                r = proto_ == 0 ? "SEARCHING...\r4100BE1FB813" : "BUS INIT: ...OK\r4100BE1FB813";
            } else {
                readyAt_ = clock_.now + (proto_ == 0 ? autoMs_ : 3000);
                r = proto_ == 0 ? "SEARCHING...\rUNABLE TO CONNECT" : "BUS INIT: ...ERROR";
            }
        } else {
            r = "OK";
        }
        out_ = r + "\r\r>";
        pos_ = 0;
    }
    int read() override {
        if (clock_.now < readyAt_ || pos_ >= out_.size()) return -1;
        return static_cast<unsigned char>(out_[pos_++]);
    }
    void flushInput() override { pos_ = out_.size(); }
    std::vector<std::string> sent;

private:
    FakeClock& clock_;
    bool autoWorks_;
    uint32_t autoMs_;
    int proto_ = 0;
    uint32_t readyAt_ = 0;
    std::string out_;
    size_t pos_ = 0;
};

void test_kline_auto_search_is_slow() {
    FakeClock clock;
    KlineElm elm(clock, true, 15000);  // la búsqueda automática tarda 15 s (CAN primero)
    ObdClient obd(elm, clock);
    TEST_ASSERT_TRUE(obd.init(0));
    bool sup[256];
    TEST_ASSERT_TRUE(obd.detect(sup));
    TEST_ASSERT_EQUAL_UINT8(3, obd.protocol());
    TEST_ASSERT_EQUAL_UINT8(3, obd.requestedProtocol());
    TEST_ASSERT_TRUE(sup[0x0C]);
}

void test_kline_clone_needs_explicit_protocol() {
    FakeClock clock;
    KlineElm elm(clock, false, 15000);  // clónico: la búsqueda automática nunca encuentra la ECU
    ObdClient obd(elm, clock);
    TEST_ASSERT_TRUE(obd.init(0));
    bool sup[256];
    TEST_ASSERT_FALSE(obd.detect(sup));  // intento 1: automático
    TEST_ASSERT_TRUE(obd.detect(sup));   // intento 2: ISO 9141-2 explícito
    TEST_ASSERT_EQUAL_UINT8(3, obd.protocol());
    TEST_ASSERT_EQUAL_UINT8(3, obd.requestedProtocol());
    for (const auto& c : elm.sent) TEST_ASSERT_TRUE_MESSAGE(isCommandAllowed(c), c.c_str());
}

void test_fixed_protocol_is_not_changed() {
    FakeClock clock;
    KlineElm elm(clock, false, 15000);
    ObdClient obd(elm, clock);
    TEST_ASSERT_TRUE(obd.init(5));  // elegido por el usuario: no se prueban otros
    bool sup[256];
    TEST_ASSERT_FALSE(obd.detect(sup));
    TEST_ASSERT_FALSE(obd.detect(sup));
    TEST_ASSERT_EQUAL_UINT8(5, obd.requestedProtocol());
}

int main() {
    UNITY_BEGIN();
    RUN_TEST(test_pid_vectors);
    RUN_TEST(test_battery_vectors);
    RUN_TEST(test_supported_vectors);
    RUN_TEST(test_dtc_vectors);
    RUN_TEST(test_whitelist);
    RUN_TEST(test_client_against_fake_elm);
    RUN_TEST(test_ignition_off);
    RUN_TEST(test_kline_auto_search_is_slow);
    RUN_TEST(test_kline_clone_needs_explicit_protocol);
    RUN_TEST(test_fixed_protocol_is_not_changed);
    return UNITY_END();
}
