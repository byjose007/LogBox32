#include "FakeElm.h"

#include <algorithm>
#include <cctype>
#include <cmath>
#include <cstdio>

namespace lb {

namespace {

uint8_t clampByte(double v) { return static_cast<uint8_t>(std::max(0.0, std::min(255.0, std::round(v)))); }

// Velocidad de un ciclo urbano de 60 s: acelera 10 s, crucero 30 s, frena 8 s, parado 12 s.
double citySpeed(double t) {
    double c = std::fmod(t, 60.0);
    if (c < 10) return c * 5.0;
    if (c < 40) return 50.0 + 3.0 * std::sin(c);
    if (c < 48) return 50.0 - (c - 40) * 6.25;
    return 0.0;
}

std::string upperNoSpaces(const std::string& s) {
    std::string o;
    for (char c : s) {
        if (c != ' ' && c != '\r' && c != '\n') o.push_back(static_cast<char>(std::toupper(static_cast<unsigned char>(c))));
    }
    return o;
}

}  // namespace

FakeElm::FakeElm(Clock& clock, SimScenario s, bool simulateLatency)
    : clock_(clock), scenario_(s), latency_(simulateLatency) {
    setScenario(s);
}

void FakeElm::setScenario(SimScenario s) {
    scenario_ = s;
    scenarioStart_ = clock_.nowMs();
    dtcs_.clear();
    if (s == SimScenario::LeanP0171) dtcs_.push_back(0x0171);
}

double FakeElm::t() const { return (clock_.nowMs() - scenarioStart_) / 1000.0; }

FakeElm::State FakeElm::state() const {
    const double tt = t();
    State s{};
    s.engineOn = scenario_ != SimScenario::IgnitionOff;
    s.battery = s.engineOn ? 14.1 + 0.05 * std::sin(tt) : 12.45;
    s.iat = 22;
    s.fuel = 62;
    s.runTime = s.engineOn ? tt : 0;
    s.mil = false;
    if (!s.engineOn) return s;

    // Calentamiento: arranca a 30 °C y sube 0,4 °C/s hasta 90 °C (termostato).
    double warm = std::min(90.0, 30.0 + 0.4 * tt);
    switch (scenario_) {
        case SimScenario::ColdIdle:
            s.speed = 0;
            s.coolant = std::min(90.0, 20.0 + 0.1 * tt);
            break;
        case SimScenario::City:
            s.speed = citySpeed(tt);
            s.coolant = warm;
            break;
        case SimScenario::Highway:
            s.speed = std::min(95.0, tt * 3.0) + 2.0 * std::sin(tt / 7.0);
            s.coolant = warm;
            break;
        case SimScenario::Overheat:
            s.speed = citySpeed(tt);
            s.coolant = tt < 150 ? warm : std::min(110.0, 90.0 + (tt - 150) * 0.5);
            break;
        case SimScenario::Alternator:
            s.speed = citySpeed(tt);
            s.coolant = warm;
            s.battery = std::max(11.6, 12.5 - tt * 0.002);
            break;
        case SimScenario::LeanP0171:
            s.speed = 60 + 5 * std::sin(tt / 9.0);
            s.coolant = 88;
            s.mil = true;
            break;
        case SimScenario::IgnitionOff:
            break;
    }
    const bool moving = s.speed > 1;
    const double idle = s.coolant < 60 ? 1100 - (s.coolant - 20) * 5 : 750;
    s.rpm = moving ? 900 + s.speed * 28 : idle + 15 * std::sin(tt * 3);
    s.throttle = moving ? 12 + s.speed * 0.2 : 8;
    s.load = moving ? 25 + s.speed * 0.3 : 22;
    s.maf = s.rpm * s.load / 9000.0;  // g/s aproximado para un 2.0 L
    s.timing = moving ? 25 : 10;
    const bool closed = s.coolant > 60;
    s.stft = closed ? 2.0 * std::sin(tt * 2) : 0;
    s.ltft = scenario_ == SimScenario::LeanP0171 ? 15.0 : 1.6;
    if (scenario_ == SimScenario::LeanP0171) s.stft += 5;
    // Sonda delantera oscilando 0,1–0,8 V en lazo cerrado; trasera estable.
    s.o2s1 = closed ? 0.45 + 0.35 * std::sin(tt * 4.0) : 0.1;
    s.o2s2 = 0.65 + 0.02 * std::sin(tt);
    return s;
}

std::string FakeElm::hex(const std::vector<uint8_t>& bytes) const {
    std::string o;
    char b[4];
    for (size_t i = 0; i < bytes.size(); ++i) {
        std::snprintf(b, sizeof b, spaces_ ? (i + 1 < bytes.size() ? "%02X " : "%02X") : "%02X", bytes[i]);
        o += b;
    }
    return o;
}

void FakeElm::write(const std::string& raw) {
    std::string cmd = upperNoSpaces(raw);
    history_.push_back(cmd);
    std::string body = respond(cmd);
    out_.clear();
    outPos_ = 0;
    if (echo_) out_ += raw;
    out_ += body + "\r\r>";
    uint32_t delay = 0;
    if (latency_) {
        bool obd = !cmd.empty() && cmd.rfind("AT", 0) != 0;
        delay = obd ? 110 : 20;  // K-line: ~100 ms por petición
        if (cmd == "ATZ") delay = 800;
    }
    readyAt_ = clock_.nowMs() + delay;
}

int FakeElm::read() {
    if (outPos_ >= out_.size()) return -1;
    if (static_cast<int32_t>(clock_.nowMs() - readyAt_) < 0) return -1;
    return static_cast<unsigned char>(out_[outPos_++]);
}

std::string FakeElm::respond(const std::string& cmd) {
    if (cmd == "ATZ") {
        echo_ = true;
        spaces_ = true;
        busInitDone_ = false;
        return "\r\rELM327 v1.5";
    }
    if (cmd == "ATI") return "ELM327 v1.5";
    if (cmd == "ATE0") {
        echo_ = false;
        return "OK";
    }
    if (cmd == "ATE1") {
        echo_ = true;
        return "OK";
    }
    if (cmd == "ATS0") {
        spaces_ = false;
        return "OK";
    }
    if (cmd == "ATL0" || cmd == "ATH0" || cmd == "ATAT1" || cmd.rfind("ATSP", 0) == 0) return "OK";
    if (cmd == "ATDPN") return "A3";
    State s = state();
    if (cmd == "ATRV") {
        char b[12];
        std::snprintf(b, sizeof b, "%.1fV", s.battery);
        return b;
    }
    if (cmd.rfind("AT", 0) == 0) return "?";
    if (!s.engineOn) return busInitDone_ ? "NO DATA" : "BUS INIT: ...ERROR";

    std::string prefix;
    if (!busInitDone_) {
        busInitDone_ = true;
        prefix = "BUS INIT: ...OK\r";
    }
    auto pidReply = [&](uint8_t mode, uint8_t pid, std::vector<uint8_t> data) {
        std::vector<uint8_t> all{static_cast<uint8_t>(mode + 0x40), pid};
        all.insert(all.end(), data.begin(), data.end());
        return prefix + reply(all);
    };
    if (cmd.size() < 2) return "?";
    const std::string mode = cmd.substr(0, 2);
    if (mode == "03" || mode == "07") {
        if (mode == "07") return prefix + "NO DATA";
        // ISO 9141-2: tramas de 3 códigos sin contador.
        std::vector<uint8_t> f{0x43};
        for (size_t i = 0; i < 3; ++i) {
            uint16_t c = i < dtcs_.size() ? dtcs_[i] : 0;
            f.push_back(static_cast<uint8_t>(c >> 8));
            f.push_back(static_cast<uint8_t>(c & 0xFF));
        }
        return prefix + reply(f);
    }
    if (mode == "04") {
        dtcs_.clear();
        distSinceClear_ = 0;
        if (scenario_ == SimScenario::LeanP0171) scenario_ = SimScenario::City;
        return prefix + "44";
    }
    if (cmd.size() < 4) return "?";
    unsigned pidU = 0;
    std::sscanf(cmd.c_str() + 2, "%2X", &pidU);
    const uint8_t pid = static_cast<uint8_t>(pidU);

    if (mode == "02") {
        if (dtcs_.empty()) return prefix + "NO DATA";
        if (pid == 0x02) return pidReply(0x02, pid, {0x00, static_cast<uint8_t>(dtcs_[0] >> 8), static_cast<uint8_t>(dtcs_[0])});
        // Datos congelados: los valores actuales sirven como aproximación.
        if (pid == 0x0C) {
            uint16_t r = static_cast<uint16_t>(780 * 4);
            return pidReply(0x02, pid, {0x00, static_cast<uint8_t>(r >> 8), static_cast<uint8_t>(r)});
        }
        if (pid == 0x05) return pidReply(0x02, pid, {0x00, clampByte(88 + 40)});
        if (pid == 0x0D) return pidReply(0x02, pid, {0x00, 0});
        if (pid == 0x06) return pidReply(0x02, pid, {0x00, clampByte(128 + 6 * 1.28)});
        if (pid == 0x07) return pidReply(0x02, pid, {0x00, clampByte(128 + 15 * 1.28)});
        if (pid == 0x04) return pidReply(0x02, pid, {0x00, clampByte(22 * 2.55)});
        return prefix + "NO DATA";
    }
    if (mode == "09") return prefix + "NO DATA";
    if (mode != "01") return "?";

    switch (pid) {
        case 0x00: return pidReply(1, pid, {0xBE, 0x1F, 0xB8, 0x13});
        case 0x20: return pidReply(1, pid, {0x80, 0x06, 0xB0, 0x10});
        case 0x01: {
            uint8_t a = static_cast<uint8_t>((s.mil ? 0x80 : 0) | (dtcs_.size() & 0x7F));
            return pidReply(1, pid, {a, 0x07, 0x65, 0x00});
        }
        case 0x03: return pidReply(1, pid, {static_cast<uint8_t>(s.coolant > 60 ? 0x02 : 0x01), 0x00});
        case 0x04: return pidReply(1, pid, {clampByte(s.load * 2.55)});
        case 0x05: return pidReply(1, pid, {clampByte(s.coolant + 40)});
        case 0x06: return pidReply(1, pid, {clampByte(128 + s.stft * 1.28)});
        case 0x07: return pidReply(1, pid, {clampByte(128 + s.ltft * 1.28)});
        case 0x0C: {
            uint16_t r = static_cast<uint16_t>(std::round(s.rpm * 4));
            return pidReply(1, pid, {static_cast<uint8_t>(r >> 8), static_cast<uint8_t>(r)});
        }
        case 0x0D: return pidReply(1, pid, {clampByte(s.speed)});
        case 0x0E: return pidReply(1, pid, {clampByte((s.timing + 64) * 2)});
        case 0x0F: return pidReply(1, pid, {clampByte(s.iat + 40)});
        case 0x10: {
            uint16_t r = static_cast<uint16_t>(std::round(s.maf * 100));
            return pidReply(1, pid, {static_cast<uint8_t>(r >> 8), static_cast<uint8_t>(r)});
        }
        case 0x11: return pidReply(1, pid, {clampByte(s.throttle * 2.55)});
        case 0x13: return pidReply(1, pid, {0x03});
        case 0x14: return pidReply(1, pid, {clampByte(s.o2s1 * 200), 0x80});
        case 0x15: return pidReply(1, pid, {clampByte(s.o2s2 * 200), 0xFF});
        case 0x1C: return pidReply(1, pid, {0x06});
        case 0x1F: {
            uint16_t r = static_cast<uint16_t>(std::min(65535.0, s.runTime));
            return pidReply(1, pid, {static_cast<uint8_t>(r >> 8), static_cast<uint8_t>(r)});
        }
        case 0x21: return pidReply(1, pid, {0x00, 0x00});
        case 0x2E: return pidReply(1, pid, {0x00});
        case 0x2F: return pidReply(1, pid, {clampByte(s.fuel * 2.55)});
        case 0x31:
            return pidReply(1, pid, {static_cast<uint8_t>(distSinceClear_ >> 8), static_cast<uint8_t>(distSinceClear_)});
        case 0x33: return pidReply(1, pid, {79});  // ~2 000 m de altitud (Sierra)
        case 0x34: return pidReply(1, pid, {0x80, 0x00, 0x80, 0x00});
        case 0x3C: return pidReply(1, pid, {0x10, 0x00});
        default: return prefix + "NO DATA";
    }
}

}  // namespace lb
