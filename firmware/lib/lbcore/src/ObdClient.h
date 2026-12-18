// Cliente del ELM327 sobre un transporte de bytes (Bluetooth clásico en el equipo, FakeElm en pruebas).
// Aplica la lista blanca de la especificación §8.6: solo modos 01, 02, 03, 04, 07, 09 y los AT permitidos.
#pragma once
#include <cstdint>
#include <string>
#include <vector>

#include "ObdDecode.h"

namespace lb {

/// Fuente de tiempo y espera, para poder simular el reloj en pruebas.
class Clock {
public:
    virtual ~Clock() = default;
    virtual uint32_t nowMs() = 0;
    virtual void sleepMs(uint32_t ms) = 0;
};

/// Transporte serie hacia el ELM327.
class ElmTransport {
public:
    virtual ~ElmTransport() = default;
    virtual bool connected() = 0;
    virtual void write(const std::string& s) = 0;
    /// Siguiente byte disponible o -1 si no hay.
    virtual int read() = 0;
    /// Descarta lo pendiente de lectura.
    virtual void flushInput() {
        while (read() >= 0) {
        }
    }
};

/// true si el comando está permitido (AT de la lista blanca o modo OBD permitido).
bool isCommandAllowed(const std::string& cmd);

struct ObdReply {
    ElmResult result = ElmResult::Timeout;
    std::string raw;
};

class ObdClient {
public:
    ObdClient(ElmTransport& t, Clock& c) : t_(t), clock_(c) {}

    /// Envía un comando y espera el prompt '>'. Rechaza comandos fuera de la lista blanca.
    ObdReply request(const std::string& cmd, uint32_t timeoutMs = 1500);

    /// Inicialización: ATZ, ATE0, ATL0, ATS0, ATH0, ATAT1, ATSP{proto}. Devuelve false si el ELM no responde.
    bool init(uint8_t protocol);

    /// Primer contacto con la ECU (0100) y detección de protocolo (ATDPN).
    /// Rellena `supportedPids` con los mapas 01-20, 21-40 y 41-60.
    /// Con protocolo automático, cada llamada prueba un candidato: búsqueda automática completa del ELM
    /// (hasta 20 s, primero CAN y luego K-line) y después ISO 9141-2, KWP2000 lento y rápido de forma
    /// explícita (los ELM327 clónicos suelen fallar la búsqueda automática en K-line). Cuando uno
    /// responde, queda fijado.
    bool detect(bool supportedPids[256]);

    /// Protocolo pedido en init (0 = automático) o el fijado tras una detección correcta.
    uint8_t requestedProtocol() const { return requested_; }

    /// Lee un PID del modo 01 y devuelve sus bytes de datos.
    ElmResult readPid(uint8_t pid, std::vector<uint8_t>& data);

    /// Tensión de batería (ATRV) en centésimas de voltio.
    std::optional<int32_t> readBattery();

    /// Códigos guardados (03), pendientes (07).
    ElmResult readDtcs(uint8_t mode, std::vector<std::string>& codes);

    /// Borra códigos (modo 04). Solo bajo petición explícita del usuario.
    ElmResult clearDtcs();

    /// Datos congelados del modo 02, trama 0, para un PID.
    ElmResult readFreeze(uint8_t pid, std::vector<uint8_t>& data);

    uint8_t protocol() const { return protocol_; }
    const std::string& elmVersion() const { return version_; }

private:
    ElmTransport& t_;
    Clock& clock_;
    uint8_t protocol_ = 0;
    uint8_t requested_ = 0;
    uint8_t autoStep_ = 0;
    std::string version_;
};

}  // namespace lb
