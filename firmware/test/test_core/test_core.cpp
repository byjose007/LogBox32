#include <unity.h>

#include <map>

#include "../vectors.h"
#include "Core.h"

using namespace lb;

void setUp() {}
void tearDown() {}

class MapView : public SignalView {
public:
    std::map<uint16_t, double> v;
    bool value(uint16_t id, double& out) const override {
        auto it = v.find(id);
        if (it == v.end()) return false;
        out = it->second;
        return true;
    }
};

static uint16_t idForKey(const std::string& key) {
    for (const auto& s : kSignals) {
        if (key == s.key) return s.id;
    }
    return 0;
}

void test_rule_vectors() {
    JsonDocument doc = loadVectors("rules/sustained.json");
    const std::string firmwareRules = "R-001 R-002 R-003 R-004 R-007 R-017 R-018 R-019";
    int ran = 0;
    for (JsonObject c : doc["cases"].as<JsonArray>()) {
        std::string rule = c["rule"].as<std::string>();
        if (firmwareRules.find(rule) == std::string::npos) continue;
        ++ran;
        LocalRules eng;
        MapView view;
        std::string got, want;
        for (JsonObject s : c["samples"].as<JsonArray>()) {
            double t = s["t"].as<double>();
            for (JsonPair kv : s["v"].as<JsonObject>()) view.v[idForKey(kv.key().c_str())] = kv.value().as<double>();
            for (const auto& tr : eng.step(t, view)) {
                if (rule != tr.ruleId) continue;
                const char* st = tr.state == RuleState::Open ? "open" : tr.state == RuleState::Closed ? "closed" : "event";
                char b[32];
                std::snprintf(b, sizeof b, "%g:%s,", t, st);
                got += b;
            }
        }
        for (JsonObject e : c["expect"].as<JsonArray>()) {
            char b[32];
            std::snprintf(b, sizeof b, "%g:%s,", e["t"].as<double>(), e["state"].as<const char*>());
            want += b;
        }
        TEST_ASSERT_EQUAL_STRING_MESSAGE(want.c_str(), got.c_str(), c["name"].as<const char*>());
    }
    TEST_ASSERT_EQUAL(10, ran);
}

void test_harsh_vectors() {
    JsonDocument doc = loadVectors("scoring/driving.json");
    for (JsonObject c : doc["harsh_events"].as<JsonArray>()) {
        TripDetector td;
        std::string got, want;
        for (JsonArray s : c["samples"].as<JsonArray>()) {
            for (const auto& e : td.onSpeed(s[0].as<double>(), s[1].as<double>())) {
                char b[48];
                std::snprintf(b, sizeof b, "%g:%s:%.1f,", e.t, e.type == TripEventType::HarshAccel ? "HARSH_ACCEL" : "HARSH_BRAKE",
                              e.value);
                got += b;
            }
        }
        for (JsonObject e : c["events"].as<JsonArray>()) {
            char b[48];
            std::snprintf(b, sizeof b, "%g:%s:%.1f,", e["t"].as<double>(), e["type"].as<const char*>(),
                          e["accel_kmhps"].as<double>());
            want += b;
        }
        TEST_ASSERT_EQUAL_STRING_MESSAGE(want.c_str(), got.c_str(), c["name"].as<const char*>());
    }
}

void test_trip_lifecycle() {
    TripDetector td;
    std::vector<TripEvent> all;
    auto add = [&](const std::vector<TripEvent>& v) { all.insert(all.end(), v.begin(), v.end()); };
    for (int t = 0; t < 8; ++t) td.onBattery(t, 12.6);
    td.onBattery(8, 9.9);  // caída de arranque
    add(td.onRpm(9, 800));
    td.onBattery(10, 14.2);
    add(td.tick(12.5));
    // 10 minutos a 36 km/h -> 6 km
    for (int t = 13; t <= 613; ++t) {
        add(td.onRpm(t, 2000));
        add(td.onSpeed(t, 36));
        td.onCoolant(90);
        add(td.tick(t));
    }
    add(td.onSpeed(614, 0));
    add(td.onRpm(615, 0));
    for (int t = 616; t <= 700; ++t) add(td.tick(t));
    TEST_ASSERT_FALSE(td.inTrip());
    TEST_ASSERT_TRUE(all.size() >= 4);
    TEST_ASSERT_EQUAL(TripEventType::TripStart, all[0].type);
    TEST_ASSERT_EQUAL(TripEventType::EngineStart, all[1].type);
    TEST_ASSERT_EQUAL_STRING("crank_v=9.90;rest_v=12.60;off_s=-1", all[1].detail.c_str());
    const TripEvent& end = all.back();
    TEST_ASSERT_EQUAL(TripEventType::TripEnd, end.type);
    TEST_ASSERT_FLOAT_WITHIN(0.05, 6.0, end.value);
    TEST_ASSERT_EQUAL_FLOAT(613, end.t);  // hora de la última muestra con el motor en marcha
}

void test_scheduler() {
    bool sup[256] = {};
    for (int p : {0x01, 0x03, 0x04, 0x05, 0x06, 0x07, 0x0C, 0x0D, 0x0E, 0x0F, 0x10, 0x11, 0x14, 0x15, 0x1F, 0x2F, 0x31, 0x33})
        sup[p] = true;
    PidScheduler s;
    s.reset(sup);
    TEST_ASSERT_TRUE(s.isSupported(sig::BATTERY_V));
    TEST_ASSERT_FALSE(s.isSupported(sig::MAP_KPA));
    // Motor parado: solo rpm, refrigerante, testigo y batería.
    std::vector<uint16_t> off;
    for (int i = 0; i < 4; ++i) off.push_back(s.next(false));
    TEST_ASSERT_EQUAL_UINT16(sig::RPM, off[0]);
    TEST_ASSERT_EQUAL_UINT16(sig::COOLANT_C, off[1]);
    TEST_ASSERT_EQUAL_UINT16(sig::MIL_ON, off[2]);
    TEST_ASSERT_EQUAL_UINT16(sig::BATTERY_V, off[3]);
    // En marcha: en 10 vueltas, rpm 10 veces, refrigerante 5, iat 2.
    s.reset(sup);
    std::map<uint16_t, int> count;
    uint32_t start = s.cycle();
    while (s.cycle() < start + 10) {
        uint16_t id = s.next(true);
        if (s.cycle() <= start + 10) count[id]++;
    }
    TEST_ASSERT_EQUAL(10, count[sig::RPM] - (count[sig::RPM] > 10 ? 1 : 0));
    TEST_ASSERT_INT_WITHIN(1, 5, count[sig::COOLANT_C]);
    TEST_ASSERT_INT_WITHIN(1, 2, count[sig::IAT_C]);
    TEST_ASSERT_EQUAL(0, count[sig::MAP_KPA]);
    TEST_ASSERT_EQUAL(0, count[sig::DTC_COUNT]);  // comparte PID 01 con mil_on
    // 3 errores con la ECU despierta: deja de pedirse.
    for (int i = 0; i < 3; ++i) s.report(sig::TIMING_DEG, false, true);
    TEST_ASSERT_FALSE(s.isSupported(sig::TIMING_DEG));
    for (int i = 0; i < 5; ++i) s.report(sig::IAT_C, false, false);
    TEST_ASSERT_TRUE(s.isSupported(sig::IAT_C));
}

void test_store_changes() {
    SignalStore st;
    st.set(sig::RPM, 800, 1);
    st.set(sig::COOLANT_C, 90, 1);
    TEST_ASSERT_EQUAL(2, st.takeChanged().size());
    st.set(sig::RPM, 800, 2);
    TEST_ASSERT_EQUAL(0, st.takeChanged().size());
    st.set(sig::MAF_GPS, 400, 3);
    double v;
    TEST_ASSERT_TRUE(st.value(sig::MAF_GPS, v));
    TEST_ASSERT_EQUAL_FLOAT(4.0f, static_cast<float>(v));
}

void test_new_codes() {
    auto n = newCodes({"P0171"}, {"P0171", "P0420"});
    TEST_ASSERT_EQUAL(1, n.size());
    TEST_ASSERT_EQUAL_STRING("P0420", n[0].c_str());
}

int main() {
    UNITY_BEGIN();
    RUN_TEST(test_rule_vectors);
    RUN_TEST(test_harsh_vectors);
    RUN_TEST(test_trip_lifecycle);
    RUN_TEST(test_scheduler);
    RUN_TEST(test_store_changes);
    RUN_TEST(test_new_codes);
    return UNITY_END();
}
