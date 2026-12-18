// Ajustes en NVS con valores por defecto (§8.7).
#pragma once
#include <Arduino.h>

namespace lb {

struct Config {
    char elmName[24] = "OBDII";
    char elmMac[18] = "";
    char elmPin[8] = "1234";
    uint8_t obdProto = 0;
    uint8_t tempWarnC = 100;
    uint8_t tempCritC = 105;
    uint8_t speedLimitKmh = 100;
    uint16_t logIntervalMs = 2000;
    bool buzzer = true;
    uint32_t blePasskey = 0;
    uint8_t simScenario = 1;

    /// Carga de NVS; genera la clave BLE de 6 dígitos en el primer arranque.
    void load();
    void save() const;
};

/// "lb-xxxxxx" a partir de la MAC base del ESP32.
String deviceId();

}  // namespace lb
