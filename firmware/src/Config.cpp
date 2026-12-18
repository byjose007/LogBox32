#include "Config.h"

#include <Preferences.h>
#include <esp_random.h>
#include <esp_system.h>

namespace lb {

namespace {
constexpr const char* kNs = "lbcfg";
constexpr uint16_t kVersion = 1;
}  // namespace

void Config::load() {
    Preferences p;
    p.begin(kNs, false);
    const bool stored = p.getUShort("ver", 0) == kVersion;
    if (stored) {
        p.getString("elm_name", elmName, sizeof elmName);
        p.getString("elm_mac", elmMac, sizeof elmMac);
        p.getString("elm_pin", elmPin, sizeof elmPin);
        obdProto = p.getUChar("obd_proto", obdProto);
        tempWarnC = p.getUChar("temp_warn_c", tempWarnC);
        tempCritC = p.getUChar("temp_crit_c", tempCritC);
        speedLimitKmh = p.getUChar("speed_limit", speedLimitKmh);
        logIntervalMs = p.getUShort("log_int_ms", logIntervalMs);
        buzzer = p.getBool("buzzer", buzzer);
        simScenario = p.getUChar("sim", simScenario);
    }
    blePasskey = p.getUInt("ble_passkey", 0);
    if (blePasskey < 100000 || blePasskey > 999999) {
        blePasskey = 100000 + esp_random() % 900000;
        p.putUInt("ble_passkey", blePasskey);
    }
    p.end();
    if (!stored) save();
}

void Config::save() const {
    Preferences p;
    p.begin(kNs, false);
    p.putUShort("ver", kVersion);
    p.putString("elm_name", elmName);
    p.putString("elm_mac", elmMac);
    p.putString("elm_pin", elmPin);
    p.putUChar("obd_proto", obdProto);
    p.putUChar("temp_warn_c", tempWarnC);
    p.putUChar("temp_crit_c", tempCritC);
    p.putUChar("speed_limit", speedLimitKmh);
    p.putUShort("log_int_ms", logIntervalMs);
    p.putBool("buzzer", buzzer);
    p.putUChar("sim", simScenario);
    p.end();
}

String deviceId() {
    uint8_t mac[6];
    esp_read_mac(mac, ESP_MAC_WIFI_STA);
    char b[12];
    snprintf(b, sizeof b, "lb-%02x%02x%02x", mac[3], mac[4], mac[5]);
    return String(b);
}

}  // namespace lb
