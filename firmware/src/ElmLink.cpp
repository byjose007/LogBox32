#include "ElmLink.h"

#include <BluetoothSerial.h>

namespace lb {

namespace {
BluetoothSerial gBt;

bool parseMac(const char* s, uint8_t out[6]) {
    unsigned v[6];
    if (sscanf(s, "%x:%x:%x:%x:%x:%x", &v[0], &v[1], &v[2], &v[3], &v[4], &v[5]) != 6) return false;
    for (int i = 0; i < 6; ++i) out[i] = static_cast<uint8_t>(v[i]);
    return true;
}
}  // namespace

void ElmLink::begin(const Config& cfg, const String& localName) {
    cfg_ = cfg;
    gBt.begin(localName, true);  // maestro
    gBt.setPin(cfg_.elmPin);
}

void ElmLink::retarget(const Config& cfg) {
    cfg_ = cfg;
    gBt.setPin(cfg_.elmPin);
    disconnect();
    backoffMs_ = 2000;
    nextAttemptMs_ = 0;
}

bool ElmLink::connected() { return gBt.connected(0); }

bool ElmLink::ensureConnected() {
    if (gBt.connected(0)) {
        if (!wasConnected_) {
            wasConnected_ = true;
            backoffMs_ = 2000;
        }
        return true;
    }
    if (wasConnected_) {
        Serial.println("[elm] enlace perdido");
        wasConnected_ = false;
    }
    if (static_cast<int32_t>(millis() - nextAttemptMs_) < 0) return false;

    bool ok = false;
    uint8_t mac[6];
    if (cfg_.elmMac[0] && parseMac(cfg_.elmMac, mac)) {
        Serial.printf("[elm] conectando a %s\n", cfg_.elmMac);
        ok = gBt.connect(mac);
    } else {
        Serial.printf("[elm] buscando \"%s\" (PIN %s)\n", cfg_.elmName, cfg_.elmPin);
        ok = gBt.connect(String(cfg_.elmName));
    }
    if (ok) {
        Serial.println("[elm] conectado");
        wasConnected_ = true;
        backoffMs_ = 2000;
        return true;
    }
    Serial.printf("[elm] sin conexión, reintento en %u s\n", static_cast<unsigned>(backoffMs_ / 1000));
    nextAttemptMs_ = millis() + backoffMs_;
    backoffMs_ = min<uint32_t>(backoffMs_ * 2, 30000);
    return false;
}

void ElmLink::scan() {
    Serial.println("[elm] buscando dispositivos Bluetooth clásicos (10 s)…");
    BTScanResults* res = gBt.discover(10000);
    if (!res || res->getCount() == 0) {
        Serial.println("[elm] no se encontró ninguno. ¿El contacto está puesto y el ELM327 encendido?");
        return;
    }
    for (int i = 0; i < res->getCount(); ++i) {
        BTAdvertisedDevice* d = res->getDevice(i);
        Serial.printf("[elm]   %-20s %s  rssi=%d\n", d->getName().c_str(), d->getAddress().toString().c_str(),
                      d->getRSSI());
    }
    Serial.println("[elm] Configura el nombre o la MAC desde la app (Ajustes > Adaptador OBD).");
}

void ElmLink::disconnect() {
    if (gBt.connected(0)) gBt.disconnect();
    wasConnected_ = false;
}

void ElmLink::write(const std::string& s) {
    gBt.write(reinterpret_cast<const uint8_t*>(s.data()), s.size());
}

int ElmLink::read() { return gBt.available() ? gBt.read() : -1; }

}  // namespace lb
