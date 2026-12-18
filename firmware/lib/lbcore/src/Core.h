// Lógica pura del firmware: sin dependencias de Arduino, probada en el entorno native.
#pragma once
#include <cstdint>
#include <mutex>
#include <optional>
#include <string>
#include <utility>
#include <vector>

#include "generated/contract.h"

namespace lb {

int signalIndex(uint16_t id);

// ---------------------------------------------------------------------------------------------
// SignalStore: último valor y marca de tiempo por señal; protegido con mutex (§8.3).
class SignalStore {
public:
    SignalStore();
    void set(uint16_t id, int32_t raw, uint32_t ms);
    void invalidate(uint16_t id);
    bool raw(uint16_t id, int32_t& out) const;
    /// Valor real (raw × escala).
    bool value(uint16_t id, double& out) const;
    /// Pares (id, raw) que cambiaron desde la última llamada.
    std::vector<std::pair<uint16_t, int32_t>> takeChanged();
    /// Todas las señales válidas.
    std::vector<std::pair<uint16_t, int32_t>> snapshot() const;

private:
    struct Slot {
        int32_t raw = 0;
        uint32_t ms = 0;
        bool valid = false;
        bool dirty = false;
    };
    mutable std::mutex mu_;
    Slot slots_[kSignalCount];
};

/// Vista de valores reales para el motor de reglas.
class SignalView {
public:
    virtual ~SignalView() = default;
    virtual bool value(uint16_t id, double& out) const = 0;
};

class StoreView : public SignalView {
public:
    explicit StoreView(const SignalStore& s) : s_(s) {}
    bool value(uint16_t id, double& out) const override { return s_.value(id, out); }

private:
    const SignalStore& s_;
};

// ---------------------------------------------------------------------------------------------
// PidScheduler (§8.4).
class PidScheduler {
public:
    void reset(const bool supportedPids[256]);
    bool isSupported(uint16_t id) const;
    /// Siguiente señal a leer (0 si no hay ninguna).
    uint16_t next(bool engineRunning);
    /// Resultado de una lectura. Con 3 errores seguidos y la ECU despierta, la señal deja de pedirse.
    void report(uint16_t id, bool ok, bool ecuAwake);
    std::vector<uint16_t> supportedSignals() const;
    uint32_t cycle() const { return cycle_; }

private:
    void buildRound(bool engineRunning);
    bool supported_[kSignalCount] = {};
    uint8_t errors_[kSignalCount] = {};
    std::vector<uint16_t> round_;
    size_t pos_ = 0;
    uint32_t cycle_ = 0;
};

// ---------------------------------------------------------------------------------------------
// Motor de reglas del firmware (reglas marcadas «firmware» en contract/rules.yaml).
enum class RuleState : uint8_t { Open, Closed, Event };

struct RuleTransition {
    const char* ruleId;
    RuleState state;
    int8_t severity;
};

struct RuleConfig {
    double coolantCritC = rules::R001_coolant_min_c;
    double coolantWarnC = rules::R002_coolant_min_c;
    double speedLimitKmh = rules::R017_speed_limit_kmh;
};

class Hysteresis {
public:
    explicit Hysteresis(double holdS = 0, double closeFactor = rules::closeFactor) : hold_(holdS), factor_(closeFactor) {}
    /// Devuelve +1 al abrir, -1 al cerrar, 0 sin cambio.
    int update(double t, bool cond);
    bool isOpen() const { return open_; }

private:
    double hold_, factor_;
    bool open_ = false;
    std::optional<double> trueSince_, falseSince_;
};

class EdgeEvent {
public:
    explicit EdgeEvent(double cooldownS = 0) : cooldown_(cooldownS) {}
    bool update(double t, bool cond);

private:
    double cooldown_;
    bool prev_ = false;
    std::optional<double> last_;
};

class LocalRules {
public:
    explicit LocalRules(RuleConfig cfg = {});
    void setConfig(RuleConfig cfg) { cfg_ = cfg; }
    std::vector<RuleTransition> step(double t, const SignalView& v);
    /// Reglas abiertas ahora mismo.
    std::vector<const char*> openRules() const;

private:
    RuleConfig cfg_;
    std::optional<double> engineOnSince_;
    Hysteresis r001_, r002_, r003_, r004_, r007_, r019_;
    EdgeEvent r017_, r018_;
};

// ---------------------------------------------------------------------------------------------
// Detección de nuevos códigos (R-008).
std::vector<std::string> newCodes(const std::vector<std::string>& previous, const std::vector<std::string>& current);

// ---------------------------------------------------------------------------------------------
// TripDetector: viajes, distancia, ralentí, aceleraciones y frenadas bruscas, arranques.
enum class TripEventType : uint8_t { TripStart, TripEnd, HarshAccel, HarshBrake, IdleLong, EngineStart };

struct TripEvent {
    TripEvent(TripEventType ty, double tt, double v = 0, std::string d = {})
        : type(ty), t(tt), value(v), detail(std::move(d)) {}
    TripEventType type;
    double t;
    double value;        // aceleración (km/h/s), minutos de ralentí…
    std::string detail;  // ENGINE_START: "crank_v=..;rest_v=..;off_s=.."; TRIP_END: resumen
};

struct TripSummary {
    double startT = 0, distanceKm = 0, maxSpeed = 0, maxCoolant = -100, idleS = 0, durationS = 0;
};

class TripDetector {
public:
    /// Llamar cada vez que se lee RPM (nullopt si la ECU no respondió).
    std::vector<TripEvent> onRpm(double t, std::optional<double> rpm);
    /// Llamar cada vez que llega una lectura nueva de velocidad. Devuelve eventos bruscos.
    std::vector<TripEvent> onSpeed(double t, double speedKmh);
    void onCoolant(double c);
    void onBattery(double t, double v);
    /// Llamar periódicamente (p. ej. cada 250 ms) para cerrar viajes por inactividad.
    std::vector<TripEvent> tick(double t);

    bool inTrip() const { return inTrip_; }
    bool engineRunning() const { return running_; }
    const TripSummary& current() const { return trip_; }
    std::optional<double> lastAccel() const { return lastAccel_; }

private:
    std::vector<TripEvent> endTrip(double t);
    bool running_ = false, inTrip_ = false;
    double lastRunningT_ = 0;
    TripSummary trip_;
    std::optional<double> lastSpeedT_, lastSpeed_, lastAccel_;
    std::optional<double> lastHarshAccel_, lastHarshBrake_;
    std::optional<double> idleSince_;
    // Arranque
    std::optional<double> restV_, engineStartT_, lastTripEndT_;
    double crankMinV_ = 99;
    bool engineStartPending_ = false;
    std::vector<std::pair<double, double>> recentBattery_;
};

std::string formatTripEnd(const TripSummary& s);

}  // namespace lb
