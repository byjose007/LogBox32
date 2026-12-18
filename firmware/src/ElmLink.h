// ElmLink: Bluetooth clásico (SPP) hacia el ELM327 por nombre o MAC, con PIN y reconexión
// con espera exponencial 2 s -> 30 s (§8.2).
#pragma once
#include <Arduino.h>

#include "Config.h"
#include "ObdClient.h"

namespace lb {

class ArduinoClock : public Clock {
public:
    uint32_t nowMs() override { return millis(); }
    void sleepMs(uint32_t ms) override { vTaskDelay(pdMS_TO_TICKS(ms ? ms : 1)); }
};

class ElmLink : public ElmTransport {
public:
    /// Inicia el Bluetooth clásico en modo maestro.
    void begin(const Config& cfg, const String& localName);
    /// Intenta conectar si toca según la espera exponencial. Devuelve true si está conectado.
    bool ensureConnected();
    void disconnect();
    /// Cambia el ELM327 de destino (tras SET_CONFIG).
    void retarget(const Config& cfg);
    /// Busca dispositivos Bluetooth clásicos durante 10 s y los imprime por el monitor serie.
    void scan();

    bool connected() override;
    void write(const std::string& s) override;
    int read() override;

private:
    Config cfg_;
    uint32_t nextAttemptMs_ = 0;
    uint32_t backoffMs_ = 2000;
    bool wasConnected_ = false;
};

}  // namespace lb
