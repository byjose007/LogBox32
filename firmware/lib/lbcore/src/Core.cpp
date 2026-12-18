#include "Core.h"

#include <algorithm>
#include <cmath>
#include <cstdio>

namespace lb {

int signalIndex(uint16_t id) {
    for (size_t i = 0; i < kSignalCount; ++i) {
        if (kSignals[i].id == id) return static_cast<int>(i);
    }
    return -1;
}

// ---------------------------------------------------------------- SignalStore
SignalStore::SignalStore() = default;

void SignalStore::set(uint16_t id, int32_t raw, uint32_t ms) {
    int i = signalIndex(id);
    if (i < 0) return;
    std::lock_guard<std::mutex> lock(mu_);
    Slot& s = slots_[i];
    if (!s.valid || s.raw != raw) s.dirty = true;
    s.raw = raw;
    s.ms = ms;
    s.valid = true;
}

void SignalStore::invalidate(uint16_t id) {
    int i = signalIndex(id);
    if (i < 0) return;
    std::lock_guard<std::mutex> lock(mu_);
    slots_[i].valid = false;
}

bool SignalStore::raw(uint16_t id, int32_t& out) const {
    int i = signalIndex(id);
    if (i < 0) return false;
    std::lock_guard<std::mutex> lock(mu_);
    if (!slots_[i].valid) return false;
    out = slots_[i].raw;
    return true;
}

bool SignalStore::value(uint16_t id, double& out) const {
    int32_t r = 0;
    if (!raw(id, r)) return false;
    out = r * kSignals[signalIndex(id)].scale;
    return true;
}

std::vector<std::pair<uint16_t, int32_t>> SignalStore::takeChanged() {
    std::vector<std::pair<uint16_t, int32_t>> out;
    std::lock_guard<std::mutex> lock(mu_);
    for (size_t i = 0; i < kSignalCount; ++i) {
        if (slots_[i].valid && slots_[i].dirty) {
            out.emplace_back(kSignals[i].id, slots_[i].raw);
            slots_[i].dirty = false;
        }
    }
    return out;
}

std::vector<std::pair<uint16_t, int32_t>> SignalStore::snapshot() const {
    std::vector<std::pair<uint16_t, int32_t>> out;
    std::lock_guard<std::mutex> lock(mu_);
    for (size_t i = 0; i < kSignalCount; ++i) {
        if (slots_[i].valid) out.emplace_back(kSignals[i].id, slots_[i].raw);
    }
    return out;
}

// ---------------------------------------------------------------- PidScheduler
void PidScheduler::reset(const bool supportedPids[256]) {
    for (size_t i = 0; i < kSignalCount; ++i) {
        const SignalDef& d = kSignals[i];
        errors_[i] = 0;
        if (d.id == sig::BATTERY_V) {
            supported_[i] = true;
        } else if (d.pid >= 0 && d.pid < 256) {
            supported_[i] = d.pid == 0x01 || supportedPids[d.pid];
        } else {
            supported_[i] = false;
        }
    }
    round_.clear();
    pos_ = 0;
    cycle_ = 0;
}

bool PidScheduler::isSupported(uint16_t id) const {
    int i = signalIndex(id);
    return i >= 0 && supported_[i];
}

std::vector<uint16_t> PidScheduler::supportedSignals() const {
    std::vector<uint16_t> out;
    for (size_t i = 0; i < kSignalCount; ++i) {
        if (supported_[i]) out.push_back(kSignals[i].id);
    }
    // dtc_count comparte el PID 01 con mil_on.
    if (isSupported(sig::MIL_ON) && !isSupported(sig::DTC_COUNT)) out.push_back(sig::DTC_COUNT);
    return out;
}

void PidScheduler::buildRound(bool engineRunning) {
    round_.clear();
    pos_ = 0;
    ++cycle_;
    std::vector<int16_t> pids;
    auto add = [&](size_t i) {
        const SignalDef& d = kSignals[i];
        if (!supported_[i]) return;
        if (d.pid >= 0) {
            if (std::find(pids.begin(), pids.end(), d.pid) != pids.end()) return;
            pids.push_back(d.pid);
        }
        round_.push_back(d.id);
    };
    if (engineRunning) {
        for (size_t i = 0; i < kSignalCount; ++i) {
            const SignalDef& d = kSignals[i];
            if (d.every == 0 || (d.pid < 0 && d.id != sig::BATTERY_V)) continue;
            if (cycle_ % d.every == 0) add(i);
        }
    } else {
        for (uint16_t id : kEngineOffSignals) {
            int i = signalIndex(id);
            if (i >= 0) add(static_cast<size_t>(i));
        }
    }
}

uint16_t PidScheduler::next(bool engineRunning) {
    for (int attempt = 0; attempt < 2; ++attempt) {
        if (pos_ >= round_.size()) buildRound(engineRunning);
        while (pos_ < round_.size()) {
            uint16_t id = round_[pos_++];
            if (isSupported(id)) return id;
        }
    }
    return 0;
}

void PidScheduler::report(uint16_t id, bool ok, bool ecuAwake) {
    int i = signalIndex(id);
    if (i < 0) return;
    if (ok) {
        errors_[i] = 0;
        return;
    }
    if (!ecuAwake || id == sig::BATTERY_V || id == sig::RPM) return;
    if (++errors_[i] >= 3) supported_[i] = false;
}

// ---------------------------------------------------------------- Reglas
int Hysteresis::update(double t, bool cond) {
    if (cond) {
        falseSince_.reset();
        if (!trueSince_) trueSince_ = t;
        if (!open_ && t - *trueSince_ >= hold_) {
            open_ = true;
            return 1;
        }
    } else {
        trueSince_.reset();
        if (!falseSince_) falseSince_ = t;
        if (open_ && t - *falseSince_ >= hold_ * factor_) {
            open_ = false;
            return -1;
        }
    }
    return 0;
}

bool EdgeEvent::update(double t, bool cond) {
    bool fire = false;
    if (cond && !prev_ && (!last_ || t - *last_ >= cooldown_)) {
        last_ = t;
        fire = true;
    }
    prev_ = cond;
    return fire;
}

LocalRules::LocalRules(RuleConfig cfg)
    : cfg_(cfg),
      r001_(rules::R001_hold_s),
      r002_(rules::R002_hold_s),
      r003_(rules::R003_hold_s),
      r004_(rules::R004_hold_s),
      r007_(rules::R007_hold_s),
      r019_(rules::R019_hold_s),
      r017_(rules::R017_cooldown_s),
      r018_(rules::R018_cooldown_s) {}

std::vector<RuleTransition> LocalRules::step(double t, const SignalView& v) {
    double rpm = 0, speed = 0, coolant = 0, battery = 0, mil = 0;
    const bool hasRpm = v.value(sig::RPM, rpm);
    const bool hasSpeed = v.value(sig::SPEED_KMH, speed);
    const bool hasCoolant = v.value(sig::COOLANT_C, coolant);
    const bool hasBattery = v.value(sig::BATTERY_V, battery);
    const bool hasMil = v.value(sig::MIL_ON, mil);

    const bool running = hasRpm && rpm > rules::engineOnRpm;
    if (running) {
        if (!engineOnSince_) engineOnSince_ = t;
    } else {
        engineOnSince_.reset();
    }
    const double runningS = engineOnSince_ ? t - *engineOnSince_ : 0;
    const bool stopped = hasSpeed && speed == 0;

    std::vector<RuleTransition> out;
    auto sustained = [&](Hysteresis& h, const char* id, int8_t sev, bool cond) {
        int r = h.update(t, cond);
        if (r != 0) out.push_back({id, r > 0 ? RuleState::Open : RuleState::Closed, sev});
    };
    auto event = [&](EdgeEvent& e, const char* id, int8_t sev, bool cond) {
        if (e.update(t, cond)) out.push_back({id, RuleState::Event, sev});
    };
    sustained(r001_, "R-001", rules::R001_severity, hasCoolant && coolant >= cfg_.coolantCritC);
    sustained(r002_, "R-002", rules::R002_severity, hasCoolant && coolant >= cfg_.coolantWarnC);
    sustained(r003_, "R-003", rules::R003_severity,
              running && runningS > rules::R003_engine_running_min_s && hasBattery && battery < rules::R003_battery_max_v);
    sustained(r004_, "R-004", rules::R004_severity, hasBattery && battery > rules::R004_battery_min_v);
    sustained(r007_, "R-007", rules::R007_severity, hasMil && mil == 1);
    sustained(r019_, "R-019", rules::R019_severity, running && stopped);
    event(r017_, "R-017", rules::R017_severity, hasSpeed && speed > cfg_.speedLimitKmh);
    event(r018_, "R-018", rules::R018_severity,
          hasCoolant && hasRpm && coolant < rules::R018_coolant_max_c && rpm > rules::R018_rpm_min);
    return out;
}

std::vector<const char*> LocalRules::openRules() const {
    std::vector<const char*> out;
    if (r001_.isOpen()) out.push_back("R-001");
    if (r002_.isOpen()) out.push_back("R-002");
    if (r003_.isOpen()) out.push_back("R-003");
    if (r004_.isOpen()) out.push_back("R-004");
    if (r007_.isOpen()) out.push_back("R-007");
    if (r019_.isOpen()) out.push_back("R-019");
    return out;
}

std::vector<std::string> newCodes(const std::vector<std::string>& previous, const std::vector<std::string>& current) {
    std::vector<std::string> out;
    for (const auto& c : current) {
        if (std::find(previous.begin(), previous.end(), c) == previous.end()) out.push_back(c);
    }
    return out;
}

// ---------------------------------------------------------------- TripDetector
std::string formatTripEnd(const TripSummary& s) {
    char b[120];
    std::snprintf(b, sizeof b, "distance_km=%.2f;duration_s=%.0f;max_speed=%.0f;max_coolant=%.0f;idle_s=%.0f", s.distanceKm,
                  s.durationS, s.maxSpeed, s.maxCoolant, s.idleS);
    return b;
}

std::vector<TripEvent> TripDetector::onRpm(double t, std::optional<double> rpm) {
    std::vector<TripEvent> ev;
    const bool run = rpm && *rpm > rules::tripStartRpm;
    if (run) {
        lastRunningT_ = t;
        if (!running_) {
            running_ = true;
            engineStartT_ = t;
            engineStartPending_ = true;
            if (!inTrip_) {
                inTrip_ = true;
                trip_ = TripSummary{};
                trip_.startT = t;
                lastSpeed_.reset();
                lastSpeedT_.reset();
                ev.push_back({TripEventType::TripStart, t});
            }
        }
    } else if (running_) {
        running_ = false;
        if (idleSince_) {
            double ep = t - *idleSince_;
            if (inTrip_) trip_.idleS += ep;
            if (ep > rules::idleFreeS) ev.push_back({TripEventType::IdleLong, t, ep / 60.0});
            idleSince_.reset();
        }
    }
    return ev;
}

std::vector<TripEvent> TripDetector::onSpeed(double t, double s) {
    std::vector<TripEvent> ev;
    if (lastSpeed_ && lastSpeedT_) {
        double dt = t - *lastSpeedT_;
        if (dt > 0 && dt <= 5) {
            double a = (s - *lastSpeed_) / dt;
            lastAccel_ = a;
            if (inTrip_) trip_.distanceKm += (s + *lastSpeed_) / 2.0 * dt / 3600.0;
            if (a > rules::harshAccelKmhps && (!lastHarshAccel_ || t - *lastHarshAccel_ >= rules::eventGapS)) {
                lastHarshAccel_ = t;
                ev.push_back({TripEventType::HarshAccel, t, std::round(a * 10) / 10});
            } else if (a < rules::harshBrakeKmhps && (!lastHarshBrake_ || t - *lastHarshBrake_ >= rules::eventGapS)) {
                lastHarshBrake_ = t;
                ev.push_back({TripEventType::HarshBrake, t, std::round(a * 10) / 10});
            }
        }
    }
    lastSpeed_ = s;
    lastSpeedT_ = t;
    if (inTrip_) trip_.maxSpeed = std::max(trip_.maxSpeed, s);
    if (running_ && s == 0) {
        if (!idleSince_) idleSince_ = t;
    } else if (idleSince_) {
        double ep = t - *idleSince_;
        if (inTrip_) trip_.idleS += ep;
        if (ep > rules::idleFreeS) ev.push_back({TripEventType::IdleLong, t, ep / 60.0});
        idleSince_.reset();
    }
    return ev;
}

void TripDetector::onCoolant(double c) {
    if (inTrip_) trip_.maxCoolant = std::max(trip_.maxCoolant, c);
}

void TripDetector::onBattery(double t, double v) {
    recentBattery_.emplace_back(t, v);
    while (!recentBattery_.empty() && recentBattery_.front().first < t - 15) recentBattery_.erase(recentBattery_.begin());
}

std::vector<TripEvent> TripDetector::endTrip(double t) {
    (void)t;
    std::vector<TripEvent> ev;
    trip_.durationS = lastRunningT_ - trip_.startT;
    inTrip_ = false;
    lastTripEndT_ = lastRunningT_;
    ev.push_back({TripEventType::TripEnd, lastRunningT_, trip_.distanceKm, formatTripEnd(trip_)});
    return ev;
}

std::vector<TripEvent> TripDetector::tick(double t) {
    std::vector<TripEvent> ev;
    if (engineStartPending_ && engineStartT_ && t - *engineStartT_ >= 3) {
        engineStartPending_ = false;
        const double st = *engineStartT_;
        double crank = 99, rest = -1;
        for (const auto& [bt, bv] : recentBattery_) {
            if (bt >= st - 5 && bt <= st + 3) crank = std::min(crank, bv);
            if (bt >= st - 10 && bt <= st - 1) rest = std::max(rest, bv);
        }
        const double off = lastTripEndT_ ? st - *lastTripEndT_ : -1;
        char b[64];
        std::snprintf(b, sizeof b, "crank_v=%.2f;rest_v=%.2f;off_s=%.0f", crank < 99 ? crank : -1.0, rest, off);
        ev.push_back({TripEventType::EngineStart, st, crank < 99 ? crank : -1.0, b});
    }
    if (inTrip_ && !running_ && t - lastRunningT_ >= rules::tripEndStoppedS) {
        auto e = endTrip(t);
        ev.insert(ev.end(), e.begin(), e.end());
    }
    return ev;
}

}  // namespace lb
