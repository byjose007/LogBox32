#include "BleServer.h"

#include <BLE2902.h>
#include <BLEDevice.h>
#include <BLESecurity.h>
#include <BLEServer.h>
#include <BLEUtils.h>
#include <esp_gap_ble_api.h>

namespace lb {

namespace {

constexpr const char* kService = "c41a0001-9b6e-4b2e-9f4a-1f3c5a7d0e01";
constexpr const char* kDeviceInfo = "c41a0002-9b6e-4b2e-9f4a-1f3c5a7d0e01";
constexpr const char* kLive = "c41a0003-9b6e-4b2e-9f4a-1f3c5a7d0e01";
constexpr const char* kEvents = "c41a0004-9b6e-4b2e-9f4a-1f3c5a7d0e01";
constexpr const char* kCommand = "c41a0005-9b6e-4b2e-9f4a-1f3c5a7d0e01";
constexpr const char* kCommandResp = "c41a0006-9b6e-4b2e-9f4a-1f3c5a7d0e01";
constexpr const char* kLogData = "c41a0007-9b6e-4b2e-9f4a-1f3c5a7d0e01";
constexpr const char* kOta = "c41a0008-9b6e-4b2e-9f4a-1f3c5a7d0e01";

BLEServer* gServer = nullptr;
BLECharacteristic *gInfo, *gLive, *gEvents, *gCmd, *gResp, *gLog, *gOta;
BLE2902 *gLiveCccd, *gEventsCccd;
volatile bool gConnected = false;
SemaphoreHandle_t gTxMutex = nullptr;
BleServer::WriteHandler gOnCommand, gOnOta;

class ServerCb : public BLEServerCallbacks {
    void onConnect(BLEServer*, esp_ble_gatts_cb_param_t* param) override {
        gConnected = true;
        // Intervalo de conexión corto para el panel en vivo (7,5–30 ms).
        esp_ble_conn_update_params_t p{};
        memcpy(p.bda, param->connect.remote_bda, sizeof(esp_bd_addr_t));
        p.min_int = 6;
        p.max_int = 24;
        p.latency = 0;
        p.timeout = 400;
        esp_ble_gap_update_conn_params(&p);
        Serial.println("[ble] móvil conectado");
    }
    void onDisconnect(BLEServer*) override {
        gConnected = false;
        Serial.println("[ble] móvil desconectado");
        BLEDevice::startAdvertising();
    }
};

class WriteCb : public BLECharacteristicCallbacks {
public:
    explicit WriteCb(bool ota) : ota_(ota) {}
    void onWrite(BLECharacteristic* c) override {
        uint8_t* d = c->getData();
        size_t n = c->getLength();
        if (ota_) {
            if (gOnOta) gOnOta(d, n);
        } else if (gOnCommand) {
            gOnCommand(d, n);
        }
    }

private:
    bool ota_;
};

class SecurityCb : public BLESecurityCallbacks {
    uint32_t onPassKeyRequest() override { return 0; }
    void onPassKeyNotify(uint32_t) override {}
    bool onConfirmPIN(uint32_t) override { return true; }
    bool onSecurityRequest() override { return true; }
    void onAuthenticationComplete(esp_ble_auth_cmpl_t r) override {
        Serial.printf("[ble] emparejamiento %s\n", r.success ? "correcto" : "fallido");
    }
};

bool send(BLECharacteristic* c, const uint8_t* d, size_t n, bool indicate) {
    if (!gConnected || !c) return false;
    if (xSemaphoreTake(gTxMutex, pdMS_TO_TICKS(200)) != pdTRUE) return false;
    c->setValue(const_cast<uint8_t*>(d), n);
    if (indicate) {
        c->indicate();
    } else {
        c->notify();
    }
    xSemaphoreGive(gTxMutex);
    return true;
}

}  // namespace

void BleServer::begin(const String& name, uint32_t passkey, WriteHandler onCommand, WriteHandler onOta) {
    gOnCommand = std::move(onCommand);
    gOnOta = std::move(onOta);
    gTxMutex = xSemaphoreCreateMutex();

    BLEDevice::init(name.c_str());
    BLEDevice::setMTU(247);
    BLEDevice::setSecurityCallbacks(new SecurityCb());
    auto* sec = new BLESecurity();
    sec->setStaticPIN(passkey);  // SC + MITM + bonding, capacidad «solo pantalla»

    gServer = BLEDevice::createServer();
    gServer->setCallbacks(new ServerCb());
    BLEService* svc = gServer->createService(BLEUUID(kService), 30);

    gInfo = svc->createCharacteristic(kDeviceInfo, BLECharacteristic::PROPERTY_READ);
    gLive = svc->createCharacteristic(kLive, BLECharacteristic::PROPERTY_NOTIFY);
    gLiveCccd = new BLE2902();
    gLive->addDescriptor(gLiveCccd);
    gEvents = svc->createCharacteristic(kEvents, BLECharacteristic::PROPERTY_INDICATE);
    gEventsCccd = new BLE2902();
    gEvents->addDescriptor(gEventsCccd);
    gCmd = svc->createCharacteristic(kCommand, BLECharacteristic::PROPERTY_WRITE);
    gCmd->setAccessPermissions(ESP_GATT_PERM_WRITE_ENC_MITM);  // solo móviles vinculados
    gCmd->setCallbacks(new WriteCb(false));
    gResp = svc->createCharacteristic(kCommandResp, BLECharacteristic::PROPERTY_NOTIFY);
    gResp->addDescriptor(new BLE2902());
    gLog = svc->createCharacteristic(kLogData, BLECharacteristic::PROPERTY_NOTIFY);
    gLog->addDescriptor(new BLE2902());
    gOta = svc->createCharacteristic(kOta, BLECharacteristic::PROPERTY_WRITE_NR);
    gOta->setAccessPermissions(ESP_GATT_PERM_WRITE_ENC_MITM);
    gOta->setCallbacks(new WriteCb(true));
    svc->start();

    BLEAdvertising* adv = BLEDevice::getAdvertising();
    adv->addServiceUUID(kService);
    adv->setScanResponse(true);
    adv->setMinPreferred(0x06);
    BLEDevice::startAdvertising();
    Serial.printf("[ble] anunciando como %s\n", name.c_str());
}

void BleServer::setDeviceInfo(const uint8_t* data, size_t len) {
    if (gInfo) gInfo->setValue(const_cast<uint8_t*>(data), len);
}

bool BleServer::connected() const { return gConnected; }
bool BleServer::liveSubscribed() const { return gConnected && gLiveCccd && gLiveCccd->getNotifications(); }
bool BleServer::eventsSubscribed() const { return gConnected && gEventsCccd && gEventsCccd->getIndications(); }

bool BleServer::notifyLive(const uint8_t* d, size_t n) { return send(gLive, d, n, false); }
bool BleServer::indicateEvent(const uint8_t* d, size_t n) { return eventsSubscribed() && send(gEvents, d, n, true); }
bool BleServer::notifyResponse(const uint8_t* d, size_t n) { return send(gResp, d, n, false); }
bool BleServer::notifyLog(const uint8_t* d, size_t n) { return send(gLog, d, n, false); }

void BleServer::clearBonds() {
    int n = esp_ble_get_bond_device_num();
    if (n <= 0) return;
    auto* list = static_cast<esp_ble_bond_dev_t*>(malloc(sizeof(esp_ble_bond_dev_t) * n));
    if (!list) return;
    esp_ble_get_bond_device_list(&n, list);
    for (int i = 0; i < n; ++i) esp_ble_remove_bond_device(list[i].bd_addr);
    free(list);
}

}  // namespace lb
