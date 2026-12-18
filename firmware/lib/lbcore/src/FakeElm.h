// ELM327 + ECU K-line simulados (ISO 9141-2) con escenarios realistas.
// Se usa en las pruebas native y en el entorno esp32dev-sim (§8.1, §16.1).
#pragma once
#include <cstdint>
#include <string>
#include <vector>

#include "ObdClient.h"

namespace lb {

enum class SimScenario : uint8_t {
    ColdIdle = 0,     // ralentí en frío, calentando
    City = 1,         // viaje urbano con paradas
    Highway = 2,      // autopista ~95 km/h
    Overheat = 3,     // recalentamiento (R-001/R-002)
    Alternator = 4,   // alternador sin carga (R-003)
    LeanP0171 = 5,    // mezcla pobre con P0171 y testigo (R-007, R-008, R-009)
    IgnitionOff = 6,  // contacto quitado: ECU dormida
};
constexpr uint8_t kSimScenarioCount = 7;

class FakeElm : public ElmTransport {
public:
    explicit FakeElm(Clock& clock, SimScenario s = SimScenario::City, bool simulateLatency = false);

    void setScenario(SimScenario s);
    SimScenario scenario() const { return scenario_; }

    bool connected() override { return true; }
    void write(const std::string& s) override;
    int read() override;

    /// Comandos recibidos (para pruebas de lista blanca).
    const std::vector<std::string>& history() const { return history_; }

    struct State {
        double rpm, speed, coolant, load, throttle, iat, maf, stft, ltft, timing, o2s1, o2s2, fuel, battery, runTime;
        bool engineOn, mil;
    };
    State state() const;

private:
    std::string respond(const std::string& cmd);
    std::string hex(const std::vector<uint8_t>& bytes) const;
    std::string reply(const std::vector<uint8_t>& bytes) const { return hex(bytes); }
    double t() const;

    Clock& clock_;
    SimScenario scenario_;
    bool latency_;
    uint32_t scenarioStart_ = 0;
    uint32_t readyAt_ = 0;
    std::string out_;
    size_t outPos_ = 0;
    std::vector<std::string> history_;
    bool echo_ = true, spaces_ = true, busInitDone_ = false;
    std::vector<uint16_t> dtcs_;
    uint32_t distSinceClear_ = 2600;
};

}  // namespace lb
