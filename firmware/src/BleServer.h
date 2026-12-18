// Servicio GATT de la especificación §7.2 (contract/ble.yaml) sobre Bluedroid,
// compatible con el Bluetooth clásico del ELM327. Emparejamiento LE Secure Connections con clave fija.
#pragma once
#include <Arduino.h>

#include <functional>

namespace lb {

class BleServer {
public:
    using WriteHandler = std::function<void(const uint8_t*, size_t)>;

    void begin(const String& name, uint32_t passkey, WriteHandler onCommand, WriteHandler onOta);
    void setDeviceInfo(const uint8_t* data, size_t len);

    bool connected() const;
    bool liveSubscribed() const;
    bool eventsSubscribed() const;

    bool notifyLive(const uint8_t* data, size_t len);
    bool indicateEvent(const uint8_t* data, size_t len);
    bool notifyResponse(const uint8_t* data, size_t len);
    bool notifyLog(const uint8_t* data, size_t len);

    /// Borra los vínculos guardados (botón «revocar» de la app, §15.1).
    void clearBonds();
};

}  // namespace lb
