// OTA por BLE (F-DEV-01): bloques por la característica Ota, verificación SHA-256 y firma ECDSA P-256,
// cambio de partición y vuelta atrás automática si el firmware nuevo no se confirma sano.
#pragma once
#include <Arduino.h>

namespace lb {

class OtaManager {
public:
    /// Llamar al principio de setup(): si el firmware nuevo ha fallado 3 arranques, vuelve al anterior.
    static void bootCheck();
    /// Llamar cuando el equipo lleva un rato funcionando bien. Devuelve true si confirmó una actualización.
    static bool markHealthy(String& previousVersion);

    /// Devuelve mensaje de error vacío si se aceptó.
    String begin(uint32_t size, const uint8_t* sha256, const uint8_t* sig, size_t sigLen, const char* version);
    void write(const uint8_t* data, size_t len);
    /// Verifica y activa la partición nueva. Mensaje de error vacío si todo está bien.
    String end();
    bool active() const { return active_; }
    uint32_t received() const { return received_; }

private:
    void abort();
    bool active_ = false;
    bool failed_ = false;
    uint32_t size_ = 0, received_ = 0;
    uint8_t sha_[32] = {};
    uint8_t sig_[80] = {};
    size_t sigLen_ = 0;
    uint32_t handle_ = 0;
    void* shaCtx_ = nullptr;
};

}  // namespace lb
