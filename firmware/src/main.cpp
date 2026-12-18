// LogBox firmware v1 (especificación §8). Tareas:
//   obd     (núcleo 1, prioridad 3): ElmLink + ObdClient + PidScheduler, comandos OBD y vigilancia de códigos.
//   logic   (núcleo 1, prioridad 2): TripDetector + LocalRules + tramas en vivo y registro, cada 250 ms.
//   ble     (núcleo 0, prioridad 2): CommandHandler.
//   storage (núcleo 1, prioridad 1): volcado a flash cada 30 s y descarga del registro (FETCH_LOG).
#include <Arduino.h>
#include <LittleFS.h>
#include <Preferences.h>
#include <pb_decode.h>
#include <pb_encode.h>

#include <atomic>
#include <cmath>

#include "BleServer.h"
#include "Config.h"
#include "Core.h"
#include "ElmLink.h"
#include "FakeElm.h"
#include "LogStore.h"
#include "ObdClient.h"
#include "OtaManager.h"
#include "logbox.pb.h"

#ifndef LB_FW_VERSION
#define LB_FW_VERSION "dev"
#endif
#ifndef LB_HW_REV
#define LB_HW_REV "devkit"
#endif

using namespace lb;

namespace {

// ------------------------------------------------------------------ estado global
Config gCfg;
String gDeviceId;
SignalStore gStore;
StoreView gView(gStore);
PidScheduler gSched;
LocalRules gRules;
TripDetector gTrip;
BleServer gBle;
OtaManager gOta;
ArduinoClock gClock;
LogStore gLog("/littlefs/log", 120 * 1024, 40 * 1024, 8 * 1024);
SemaphoreHandle_t gLogMutex;
SemaphoreHandle_t gRulesMutex;

#ifdef LB_SIM
FakeElm gElm(gClock, SimScenario::City, true);
#else
ElmLink gElm;
#endif
ObdClient gObd(gElm, gClock);

std::atomic<uint32_t> gSeq{0};
std::atomic<int64_t> gEpochOffset{0};
std::atomic<bool> gElmReady{false}, gEcuAwake{false}, gRetarget{false}, gSimChange{false};
std::atomic<uint32_t> gObdHeartbeat{0};
uint32_t gNvsSeqWritten = 0;

struct Reading {
    uint16_t id;
    bool ok;
    int32_t raw;
    uint32_t ms;
};
struct RawCmd {
    uint16_t len;
    uint8_t data[logbox_v1_Command_size];
};
struct ObdCmd {
    uint32_t id;
    logbox_v1_Command_Type type;
};
struct FetchReq {
    uint32_t cmdId;
    uint32_t fromSeq;
};

QueueHandle_t gReadingQ, gCmdQ, gObdCmdQ, gFetchQ, gBuzzQ;

constexpr int kBuzzerPin = 25;

// ------------------------------------------------------------------ utilidades
uint32_t nextSeq() {
    uint32_t s = ++gSeq;
    if (s - gNvsSeqWritten >= 100) {
        Preferences p;
        p.begin("lbseq", false);
        p.putUInt("seq", s);
        p.end();
        gNvsSeqWritten = s;
    }
    return s;
}

uint64_t nowEpochMs() {
    int64_t off = gEpochOffset.load();
    return off == 0 ? 0 : static_cast<uint64_t>(off + static_cast<int64_t>(millis()));
}

double nowS() { return millis() / 1000.0; }

bool engineRunning() {
    double rpm = 0;
    return gStore.value(sig::RPM, rpm) && rpm > rules::engineOnRpm;
}

template <typename T>
size_t encode(const pb_msgdesc_t* fields, const T& msg, uint8_t* buf, size_t cap) {
    pb_ostream_t s = pb_ostream_from_buffer(buf, cap);
    return pb_encode(&s, fields, &msg) ? s.bytes_written : 0;
}

void respond(uint32_t id, logbox_v1_Status st, const char* message = "", const uint8_t* payload = nullptr,
             size_t len = 0) {
    logbox_v1_CommandResponse r = logbox_v1_CommandResponse_init_zero;
    r.id = id;
    r.status = st;
    strlcpy(r.message, message, sizeof r.message);
    if (payload && len <= sizeof r.payload.bytes) {
        memcpy(r.payload.bytes, payload, len);
        r.payload.size = len;
    }
    uint8_t buf[logbox_v1_CommandResponse_size];
    size_t n = encode(logbox_v1_CommandResponse_fields, r, buf, sizeof buf);
    if (n) gBle.notifyResponse(buf, n);
}

void buzz(int8_t severity) {
    if (!gCfg.buzzer || severity < 3) return;
    xQueueSend(gBuzzQ, &severity, 0);
}

/// Publica un evento: por BLE si hay un móvil suscrito; si no, al registro en flash.
void emitEvent(logbox_v1_EventType type, logbox_v1_Severity sev, const char* ruleId, const char* detail,
               const std::vector<std::pair<uint16_t, int32_t>>& snapshot = {}) {
    logbox_v1_Event e = logbox_v1_Event_init_zero;
    e.seq = nextSeq();
    e.epoch_ms = nowEpochMs();
    e.uptime_ms = millis();
    e.type = type;
    e.severity = sev;
    if (ruleId) strlcpy(e.rule_id, ruleId, sizeof e.rule_id);
    if (detail) strlcpy(e.detail, detail, sizeof e.detail);
    for (const auto& [id, raw] : snapshot) {
        if (e.snapshot_count >= 16) break;
        e.snapshot[e.snapshot_count++] = {id, raw};
    }
    uint8_t buf[logbox_v1_Event_size];
    size_t n = encode(logbox_v1_Event_fields, e, buf, sizeof buf);
    Serial.printf("[evt] #%u tipo=%d sev=%d %s %s\n", static_cast<unsigned>(e.seq), type, sev, e.rule_id, e.detail);
    if (!n) return;
    if (gBle.indicateEvent(buf, n)) return;
    if (xSemaphoreTake(gLogMutex, pdMS_TO_TICKS(500)) == pdTRUE) {
        gLog.append(LogKind::Event, e.seq, buf, static_cast<uint16_t>(n));
        xSemaphoreGive(gLogMutex);
    }
}

void publishDeviceInfo() {
    logbox_v1_DeviceInfo d = logbox_v1_DeviceInfo_init_zero;
    strlcpy(d.device_id, gDeviceId.c_str(), sizeof d.device_id);
    strlcpy(d.fw_version, LB_FW_VERSION, sizeof d.fw_version);
    strlcpy(d.hw_rev, LB_HW_REV, sizeof d.hw_rev);
    strlcpy(d.elm_version, gObd.elmVersion().c_str(), sizeof d.elm_version);
    d.obd_protocol = gObd.protocol();
    d.elm_connected = gElmReady;
    d.ecu_awake = gEcuAwake;
    d.schema_version = kSchemaVersion;
    if (gEcuAwake) {
        for (uint16_t id : gSched.supportedSignals()) {
            if (d.supported_signals_count < 40) d.supported_signals[d.supported_signals_count++] = id;
        }
    }
    uint8_t buf[logbox_v1_DeviceInfo_size];
    size_t n = encode(logbox_v1_DeviceInfo_fields, d, buf, sizeof buf);
    gBle.setDeviceInfo(buf, n);
}

void pushReading(uint16_t id, bool ok, int32_t raw = 0) {
    Reading r{id, ok, raw, millis()};
    xQueueSend(gReadingQ, &r, 0);
}

// ------------------------------------------------------------------ OBD
constexpr uint8_t kFreezePids[] = {0x04, 0x05, 0x06, 0x07, 0x0C, 0x0D, 0x0F, 0x11};

std::vector<std::pair<uint16_t, int32_t>> readFreezeFrame() {
    std::vector<std::pair<uint16_t, int32_t>> out;
    for (uint8_t pid : kFreezePids) {
        std::vector<uint8_t> d;
        if (gObd.readFreeze(pid, d) != ElmResult::Ok) continue;
        for (const auto& s : kSignals) {
            if (s.pid != pid) continue;
            if (auto v = decodeSignal(s.id, d)) out.emplace_back(s.id, *v);
        }
    }
    return out;
}

std::vector<std::string> loadSavedCodes() {
    Preferences p;
    p.begin("lbdtc", false);
    String s = p.getString("codes", "");
    p.end();
    std::vector<std::string> out;
    int start = 0;
    while (start < static_cast<int>(s.length())) {
        int c = s.indexOf(',', start);
        if (c < 0) c = s.length();
        if (c > start) out.emplace_back(s.substring(start, c).c_str());
        start = c + 1;
    }
    return out;
}

std::string joinCodes(const std::vector<std::string>& v) {
    std::string s;
    for (const auto& c : v) s += (s.empty() ? "" : ",") + c;
    return s;
}

void saveCodes(const std::vector<std::string>& v) {
    Preferences p;
    p.begin("lbdtc", false);
    p.putString("codes", joinCodes(v).c_str());
    p.end();
}

/// R-008 y F-DIAG-03: lee los códigos y, si hay uno nuevo, sus datos congelados.
void checkDtcs() {
    std::vector<std::string> cur;
    if (gObd.readDtcs(0x03, cur) != ElmResult::Ok) return;
    auto prev = loadSavedCodes();
    auto fresh = newCodes(prev, cur);
    if (!fresh.empty()) {
        auto ff = readFreezeFrame();
        emitEvent(logbox_v1_EventType_DTC_NEW, logbox_v1_Severity_MEDIUM, "R-008", joinCodes(fresh).c_str(), ff);
        buzz(logbox_v1_Severity_HIGH);
    } else if (cur.empty() && !prev.empty()) {
        emitEvent(logbox_v1_EventType_DTC_CLEARED, logbox_v1_Severity_INFO, nullptr, joinCodes(prev).c_str());
    }
    if (cur != prev) saveCodes(cur);
}

void handleObdCommand(const ObdCmd& c) {
    if (!gEcuAwake) {
        respond(c.id, logbox_v1_Status_ECU_ASLEEP, "ECU dormida");
        return;
    }
    uint8_t buf[200];
    switch (c.type) {
        case logbox_v1_Command_Type_READ_DTC: {
            logbox_v1_DtcReport rep = logbox_v1_DtcReport_init_zero;
            std::vector<std::string> stored, pending;
            if (gObd.readDtcs(0x03, stored) != ElmResult::Ok) {
                respond(c.id, logbox_v1_Status_ERROR, "sin respuesta");
                return;
            }
            gObd.readDtcs(0x07, pending);
            for (auto* list : {&stored, &pending}) {
                for (const auto& code : *list) {
                    if (rep.codes_count >= 16) break;
                    auto& d = rep.codes[rep.codes_count++];
                    strlcpy(d.code, code.c_str(), sizeof d.code);
                    d.kind = list == &stored ? logbox_v1_DtcCode_Kind_STORED : logbox_v1_DtcCode_Kind_PENDING;
                }
            }
            double mil = 0;
            rep.mil_on = gStore.value(sig::MIL_ON, mil) && mil == 1;
            size_t n = encode(logbox_v1_DtcReport_fields, rep, buf, sizeof buf);
            respond(c.id, logbox_v1_Status_OK, "", buf, n);
            break;
        }
        case logbox_v1_Command_Type_CLEAR_DTC: {
            auto prev = loadSavedCodes();
            if (gObd.clearDtcs() != ElmResult::Ok) {
                respond(c.id, logbox_v1_Status_ERROR, "la ECU rechazó el borrado");
                return;
            }
            saveCodes({});
            emitEvent(logbox_v1_EventType_DTC_CLEARED, logbox_v1_Severity_INFO, nullptr, joinCodes(prev).c_str());
            respond(c.id, logbox_v1_Status_OK, "borrados");
            break;
        }
        case logbox_v1_Command_Type_READ_FREEZE_FRAME: {
            logbox_v1_FreezeFrame ff = logbox_v1_FreezeFrame_init_zero;
            std::vector<uint8_t> d;
            if (gObd.readFreeze(0x02, d) == ElmResult::Ok && d.size() >= 2) {
                strlcpy(ff.dtc, dtcToString(d[0], d[1]).c_str(), sizeof ff.dtc);
            }
            for (const auto& [id, raw] : readFreezeFrame()) {
                if (ff.values_count < 20) ff.values[ff.values_count++] = {id, raw};
            }
            size_t n = encode(logbox_v1_FreezeFrame_fields, ff, buf, sizeof buf);
            respond(c.id, ff.values_count ? logbox_v1_Status_OK : logbox_v1_Status_NOT_SUPPORTED, "", buf, n);
            break;
        }
        case logbox_v1_Command_Type_READ_READINESS: {
            std::vector<uint8_t> d;
            if (gObd.readPid(0x01, d) != ElmResult::Ok || d.size() < 4) {
                respond(c.id, logbox_v1_Status_ERROR, "sin respuesta");
                return;
            }
            logbox_v1_Readiness r = logbox_v1_Readiness_init_zero;
            memcpy(r.raw.bytes, d.data(), 4);
            r.raw.size = 4;
            size_t n = encode(logbox_v1_Readiness_fields, r, buf, sizeof buf);
            respond(c.id, logbox_v1_Status_OK, "", buf, n);
            break;
        }
        default:
            respond(c.id, logbox_v1_Status_NOT_SUPPORTED);
    }
}

void readSignal(uint16_t id, uint32_t& lastValid) {
    const int idx = signalIndex(id);
    if (idx < 0) return;
    if (id == sig::BATTERY_V) {
        if (auto v = gObd.readBattery()) {
            gStore.set(id, *v, millis());
            pushReading(id, true, *v);
        }
        return;
    }
    const SignalDef& def = kSignals[idx];
    std::vector<uint8_t> d;
    ElmResult r = gObd.readPid(static_cast<uint8_t>(def.pid), d);
    if (r == ElmResult::Ok) {
        lastValid = millis();
        gSched.report(id, true, true);
        for (const auto& s : kSignals) {  // el PID 01 da testigo y número de códigos
            if (s.pid != def.pid) continue;
            if (auto v = decodeSignal(s.id, d)) {
                int32_t before = 0;
                bool had = gStore.raw(s.id, before);
                gStore.set(s.id, *v, millis());
                pushReading(s.id, true, *v);
                if (s.id == sig::MIL_ON && had && before != *v) {
                    emitEvent(*v ? logbox_v1_EventType_MIL_ON : logbox_v1_EventType_MIL_OFF, logbox_v1_Severity_HIGH,
                              nullptr, nullptr);
                }
                if (s.id == sig::DTC_COUNT && (!had || before != *v)) checkDtcs();
            }
        }
    } else {
        gSched.report(id, false, gEcuAwake);
        if (id == sig::RPM) pushReading(id, false);
        if (r == ElmResult::Timeout && !gElm.connected()) gElmReady = false;
    }
}

void obdTask(void*) {
    bool supported[256];
    uint32_t lastValid = 0, lastBat = 0, lastDetect = 0;
    for (;;) {
        gObdHeartbeat = millis();
#ifdef LB_SIM
        if (gSimChange.exchange(false)) {
            gElm.setScenario(static_cast<SimScenario>(gCfg.simScenario % kSimScenarioCount));
            gEcuAwake = false;
        }
#else
        if (gRetarget.exchange(false)) {
            gElm.retarget(gCfg);
            gElmReady = false;
        }
        if (!gElm.ensureConnected()) {
            if (gElmReady || gEcuAwake) {
                gElmReady = false;
                gEcuAwake = false;
                publishDeviceInfo();
            }
            vTaskDelay(pdMS_TO_TICKS(200));
            continue;
        }
#endif
        if (!gElmReady) {
            gElmReady = gObd.init(gCfg.obdProto);
            Serial.printf("[obd] ELM327 %s %s\n", gElmReady ? "listo" : "no responde", gObd.elmVersion().c_str());
            publishDeviceInfo();
            if (!gElmReady) {
#ifndef LB_SIM
                gElm.disconnect();
#endif
                vTaskDelay(pdMS_TO_TICKS(1000));
                continue;
            }
        }

        ObdCmd cmd;
        while (xQueueReceive(gObdCmdQ, &cmd, 0) == pdTRUE) handleObdCommand(cmd);

        const uint32_t now = millis();
        if (!gEcuAwake) {
            // ECU dormida: batería cada 2 s, intento de contacto cada 3 s (§8.4).
            if (now - lastBat >= 2000) {
                lastBat = now;
                readSignal(sig::BATTERY_V, lastValid);
            }
            if (now - lastDetect >= 3000) {
                lastDetect = millis();
                const uint8_t tried = gObd.requestedProtocol();
                if (gObd.detect(supported)) {
                    if (gCfg.obdProto == 0 && gObd.requestedProtocol() != 0) {
                        // Protocolo encontrado en automático: se guarda para conectar al instante la próxima vez.
                        gCfg.obdProto = gObd.requestedProtocol();
                        gCfg.save();
                        Serial.printf("[obd] protocolo %u guardado\n", gCfg.obdProto);
                    }
                    gEcuAwake = true;
                    lastValid = millis();
                    gSched.reset(supported);
                    Serial.printf("[obd] ECU despierta, protocolo %u, %u señales\n", gObd.protocol(),
                                  static_cast<unsigned>(gSched.supportedSignals().size()));
                    publishDeviceInfo();
                    checkDtcs();
                } else {
                    Serial.printf("[obd] la ECU no responde (protocolo %s)\n",
                                  tried == 0 ? "automático/K-line" : String(tried).c_str());
                    pushReading(sig::RPM, false);
                }
            }
            vTaskDelay(pdMS_TO_TICKS(50));
            continue;
        }

        uint16_t id = gSched.next(engineRunning());
        if (id) readSignal(id, lastValid);
        if (millis() - lastValid > 5000) {
            Serial.println("[obd] la ECU dejó de responder");
            gEcuAwake = false;
            gStore.invalidate(sig::RPM);
            gStore.invalidate(sig::SPEED_KMH);
            pushReading(sig::RPM, false);
            publishDeviceInfo();
        }
        vTaskDelay(pdMS_TO_TICKS(5));
    }
}

// ------------------------------------------------------------------ lógica
logbox_v1_Severity sevOf(int8_t s) {
    return s < 0 ? logbox_v1_Severity_MEDIUM : static_cast<logbox_v1_Severity>(s);
}

void encodeFrame(const std::vector<std::pair<uint16_t, int32_t>>& values, size_t from, logbox_v1_LiveFrame& f) {
    f = logbox_v1_LiveFrame_init_zero;
    f.seq = nextSeq();
    f.epoch_ms = nowEpochMs();
    f.uptime_ms = millis();
    for (size_t i = from; i < values.size() && f.values_count < 32; ++i) f.values[f.values_count++] = {values[i].first, values[i].second};
}

void handleTripEvents(const std::vector<TripEvent>& evs) {
    char b[96];
    for (const auto& e : evs) {
        switch (e.type) {
            case TripEventType::TripStart:
                emitEvent(logbox_v1_EventType_TRIP_START, logbox_v1_Severity_INFO, nullptr, nullptr);
                break;
            case TripEventType::TripEnd:
                emitEvent(logbox_v1_EventType_TRIP_END, logbox_v1_Severity_INFO, nullptr, e.detail.c_str());
                break;
            case TripEventType::EngineStart:
                emitEvent(logbox_v1_EventType_ENGINE_START, logbox_v1_Severity_INFO, nullptr, e.detail.c_str());
                break;
            case TripEventType::HarshAccel:
            case TripEventType::HarshBrake: {
                int32_t spd = 0;
                gStore.raw(sig::SPEED_KMH, spd);
                emitEvent(e.type == TripEventType::HarshAccel ? logbox_v1_EventType_HARSH_ACCEL
                                                              : logbox_v1_EventType_HARSH_BRAKE,
                          logbox_v1_Severity_LOW, nullptr, nullptr,
                          {{sig::ACCEL_KMHPS, static_cast<int32_t>(std::lround(e.value * 10))}, {sig::SPEED_KMH, spd}});
                break;
            }
            case TripEventType::IdleLong:
                snprintf(b, sizeof b, "minutes=%.1f", e.value);
                emitEvent(logbox_v1_EventType_IDLE_LONG, logbox_v1_Severity_LOW, "R-019", b);
                break;
        }
    }
}

void logicTask(void*) {
    uint32_t lastLog = 0;
    bool healthChecked = false;
    bool linkResetDone = false;
    for (;;) {
        const uint32_t start = millis();
        Reading r;
        while (xQueueReceive(gReadingQ, &r, 0) == pdTRUE) {
            const double t = r.ms / 1000.0;
            const double v = r.raw * kSignals[signalIndex(r.id)].scale;
            switch (r.id) {
                case sig::RPM:
                    handleTripEvents(gTrip.onRpm(t, r.ok ? std::optional<double>(v) : std::nullopt));
                    break;
                case sig::SPEED_KMH:
                    if (!r.ok) break;
                    handleTripEvents(gTrip.onSpeed(t, v));
                    if (auto a = gTrip.lastAccel()) gStore.set(sig::ACCEL_KMHPS, static_cast<int32_t>(std::lround(*a * 10)), r.ms);
                    break;
                case sig::COOLANT_C:
                    gTrip.onCoolant(v);
                    break;
                case sig::BATTERY_V:
                    gTrip.onBattery(t, v);
                    break;
                case sig::MAF_GPS: {
                    // §12.4 con k = 1; la app aplica el factor de calibración del vehículo.
                    double lph = v * 3600.0 / (14.7 * 745.0);
                    gStore.set(sig::FUEL_RATE_LPH, static_cast<int32_t>(std::lround(lph * 100)), r.ms);
                    break;
                }
                default:
                    break;
            }
        }
        handleTripEvents(gTrip.tick(nowS()));

        std::vector<RuleTransition> trs;
        if (xSemaphoreTake(gRulesMutex, pdMS_TO_TICKS(50)) == pdTRUE) {
            trs = gRules.step(nowS(), gView);
            xSemaphoreGive(gRulesMutex);
        }
        for (const auto& tr : trs) {
            auto snap = gStore.snapshot();
            if (snap.size() > 16) snap.resize(16);
            if (tr.state == RuleState::Event) {
                bool overspeed = strcmp(tr.ruleId, "R-017") == 0;
                emitEvent(overspeed ? logbox_v1_EventType_OVERSPEED_START : logbox_v1_EventType_COLD_HIGH_RPM,
                          sevOf(tr.severity), tr.ruleId, nullptr, snap);
            } else {
                bool open = tr.state == RuleState::Open;
                emitEvent(open ? logbox_v1_EventType_ALERT_RAISED : logbox_v1_EventType_ALERT_CLEARED, sevOf(tr.severity),
                          tr.ruleId, nullptr, snap);
                if (open) buzz(tr.severity);
            }
        }

        if (gBle.liveSubscribed()) {
            auto changed = gStore.takeChanged();
            for (size_t i = 0; i < changed.size(); i += 32) {
                logbox_v1_LiveFrame f;
                encodeFrame(changed, i, f);
                uint8_t buf[logbox_v1_LiveFrame_size];
                size_t n = encode(logbox_v1_LiveFrame_fields, f, buf, sizeof buf);
                if (n) gBle.notifyLive(buf, n);
            }
        } else if (millis() - lastLog >= gCfg.logIntervalMs && gEcuAwake) {
            lastLog = millis();
            logbox_v1_LiveFrame f;
            encodeFrame(gStore.snapshot(), 0, f);
            uint8_t buf[logbox_v1_LiveFrame_size];
            size_t n = encode(logbox_v1_LiveFrame_fields, f, buf, sizeof buf);
            if (n && xSemaphoreTake(gLogMutex, pdMS_TO_TICKS(100)) == pdTRUE) {
                gLog.append(LogKind::Frame, f.seq, buf, static_cast<uint16_t>(n));
                xSemaphoreGive(gLogMutex);
            }
        }

        // Perro guardián de la tarea obd (§8.6): 30 s -> reinicio del enlace; 60 s -> reinicio del equipo.
        const uint32_t stall = millis() - gObdHeartbeat.load();
        if (stall > 60000) {
            Serial.println("[wdt] la tarea obd no avanza; reiniciando");
            delay(100);
            esp_restart();
        } else if (stall > 30000 && !linkResetDone) {
            linkResetDone = true;
            gElmReady = false;
#ifndef LB_SIM
            gElm.disconnect();
#endif
        } else if (stall < 30000) {
            linkResetDone = false;
        }

        if (!healthChecked && millis() > 60000) {
            healthChecked = true;
            String prev;
            if (OtaManager::markHealthy(prev)) {
                String d = prev + ";" + LB_FW_VERSION;
                emitEvent(logbox_v1_EventType_FW_UPDATED, logbox_v1_Severity_INFO, nullptr, d.c_str());
            }
        }

        const uint32_t spent = millis() - start;
        vTaskDelay(pdMS_TO_TICKS(spent < 250 ? 250 - spent : 1));
    }
}

// ------------------------------------------------------------------ comandos BLE
void applyConfig(const logbox_v1_DeviceConfig& c) {
    bool elmChanged = false;
    if (c.has_elm_name) {
        strlcpy(gCfg.elmName, c.elm_name, sizeof gCfg.elmName);
        elmChanged = true;
    }
    if (c.has_elm_mac) {
        strlcpy(gCfg.elmMac, c.elm_mac, sizeof gCfg.elmMac);
        elmChanged = true;
    }
    if (c.has_elm_pin) {
        strlcpy(gCfg.elmPin, c.elm_pin, sizeof gCfg.elmPin);
        elmChanged = true;
    }
    if (c.has_obd_proto) {
        gCfg.obdProto = c.obd_proto;
        gElmReady = false;
    }
    if (c.has_temp_warn_c) gCfg.tempWarnC = c.temp_warn_c;
    if (c.has_temp_crit_c) gCfg.tempCritC = c.temp_crit_c;
    if (c.has_speed_limit_kmh) gCfg.speedLimitKmh = c.speed_limit_kmh;
    if (c.has_log_interval_ms) gCfg.logIntervalMs = max<uint32_t>(500, c.log_interval_ms);
    if (c.has_buzzer) gCfg.buzzer = c.buzzer;
    if (c.has_sim_scenario) {
        gCfg.simScenario = c.sim_scenario;
        gSimChange = true;
    }
    gCfg.save();
    RuleConfig rc;
    rc.coolantCritC = gCfg.tempCritC;
    rc.coolantWarnC = gCfg.tempWarnC;
    rc.speedLimitKmh = gCfg.speedLimitKmh;
    if (xSemaphoreTake(gRulesMutex, pdMS_TO_TICKS(200)) == pdTRUE) {
        gRules.setConfig(rc);
        xSemaphoreGive(gRulesMutex);
    }
    if (elmChanged) gRetarget = true;
}

void handleCommand(const RawCmd& raw) {
    logbox_v1_Command c = logbox_v1_Command_init_zero;
    pb_istream_t s = pb_istream_from_buffer(raw.data, raw.len);
    if (!pb_decode(&s, logbox_v1_Command_fields, &c)) {
        respond(0, logbox_v1_Status_ERROR, "comando ilegible");
        return;
    }
    switch (c.type) {
        case logbox_v1_Command_Type_PING:
            respond(c.id, logbox_v1_Status_OK, LB_FW_VERSION);
            break;
        case logbox_v1_Command_Type_SET_TIME:
            gEpochOffset = static_cast<int64_t>(c.arg_u64) - static_cast<int64_t>(millis());
            respond(c.id, logbox_v1_Status_OK);
            break;
        case logbox_v1_Command_Type_READ_DTC:
        case logbox_v1_Command_Type_CLEAR_DTC:
        case logbox_v1_Command_Type_READ_FREEZE_FRAME:
        case logbox_v1_Command_Type_READ_READINESS: {
            ObdCmd oc{c.id, c.type};
            if (xQueueSend(gObdCmdQ, &oc, 0) != pdTRUE) respond(c.id, logbox_v1_Status_BUSY);
            break;
        }
        case logbox_v1_Command_Type_FETCH_LOG: {
            FetchReq f{c.id, static_cast<uint32_t>(c.arg_u64)};
            if (xQueueSend(gFetchQ, &f, 0) != pdTRUE) respond(c.id, logbox_v1_Status_BUSY);
            break;
        }
        case logbox_v1_Command_Type_ACK_LOG:
            if (xSemaphoreTake(gLogMutex, pdMS_TO_TICKS(1000)) == pdTRUE) {
                gLog.ack(static_cast<uint32_t>(c.arg_u64));
                xSemaphoreGive(gLogMutex);
            }
            respond(c.id, logbox_v1_Status_OK);
            break;
        case logbox_v1_Command_Type_SET_CONFIG: {
            logbox_v1_DeviceConfig dc = logbox_v1_DeviceConfig_init_zero;
            pb_istream_t ps = pb_istream_from_buffer(c.payload.bytes, c.payload.size);
            if (!pb_decode(&ps, logbox_v1_DeviceConfig_fields, &dc)) {
                respond(c.id, logbox_v1_Status_ERROR, "configuración ilegible");
                break;
            }
            applyConfig(dc);
            respond(c.id, logbox_v1_Status_OK);
            break;
        }
        case logbox_v1_Command_Type_OTA_BEGIN: {
            logbox_v1_OtaBegin ob = logbox_v1_OtaBegin_init_zero;
            pb_istream_t ps = pb_istream_from_buffer(c.payload.bytes, c.payload.size);
            if (!pb_decode(&ps, logbox_v1_OtaBegin_fields, &ob) || ob.sha256.size != 32) {
                respond(c.id, logbox_v1_Status_ERROR, "OTA ilegible");
                break;
            }
            String err = gOta.begin(ob.size, ob.sha256.bytes, ob.signature.bytes, ob.signature.size, ob.version);
            respond(c.id, err.isEmpty() ? logbox_v1_Status_OK : logbox_v1_Status_ERROR, err.c_str());
            break;
        }
        case logbox_v1_Command_Type_OTA_END: {
            String err = gOta.end();
            respond(c.id, err.isEmpty() ? logbox_v1_Status_OK : logbox_v1_Status_ERROR, err.c_str());
            if (err.isEmpty()) {
                delay(800);
                esp_restart();
            }
            break;
        }
        case logbox_v1_Command_Type_REBOOT:
            respond(c.id, logbox_v1_Status_OK);
            delay(300);
            esp_restart();
            break;
        default:
            respond(c.id, logbox_v1_Status_NOT_SUPPORTED, "no disponible");
    }
}

void bleTask(void*) {
    RawCmd raw;
    for (;;) {
        if (xQueueReceive(gCmdQ, &raw, portMAX_DELAY) == pdTRUE) handleCommand(raw);
    }
}

// ------------------------------------------------------------------ almacenamiento
void storageTask(void*) {
    uint32_t lastFlush = millis();
    FetchReq req;
    for (;;) {
        if (xQueueReceive(gFetchQ, &req, pdMS_TO_TICKS(1000)) == pdTRUE) {
            size_t sent = 0;
            if (xSemaphoreTake(gLogMutex, pdMS_TO_TICKS(2000)) == pdTRUE) {
                gLog.flush();
                uint8_t buf[logbox_v1_LogChunk_size];
                gLog.forEach(req.fromSeq, [&](LogKind kind, uint32_t, const uint8_t* d, uint16_t len) {
                    logbox_v1_LogChunk ch = logbox_v1_LogChunk_init_zero;
                    ch.has_record = true;
                    pb_istream_t s = pb_istream_from_buffer(d, len);
                    bool ok = kind == LogKind::Frame
                                  ? pb_decode(&s, logbox_v1_LiveFrame_fields, &ch.record.kind.frame)
                                  : pb_decode(&s, logbox_v1_Event_fields, &ch.record.kind.event);
                    if (!ok) return true;
                    ch.record.which_kind = kind == LogKind::Frame ? logbox_v1_LogRecord_frame_tag : logbox_v1_LogRecord_event_tag;
                    size_t n = encode(logbox_v1_LogChunk_fields, ch, buf, sizeof buf);
                    if (!gBle.notifyLog(buf, n)) return false;
                    ++sent;
                    vTaskDelay(pdMS_TO_TICKS(8));  // control de flujo
                    return true;
                });
                xSemaphoreGive(gLogMutex);
            }
            logbox_v1_LogChunk last = logbox_v1_LogChunk_init_zero;
            last.last = true;
            uint8_t b[8];
            size_t n = encode(logbox_v1_LogChunk_fields, last, b, sizeof b);
            gBle.notifyLog(b, n);
            char msg[24];
            snprintf(msg, sizeof msg, "%u registros", static_cast<unsigned>(sent));
            respond(req.cmdId, logbox_v1_Status_OK, msg);
        }
        if (millis() - lastFlush >= 30000) {
            lastFlush = millis();
            if (xSemaphoreTake(gLogMutex, pdMS_TO_TICKS(500)) == pdTRUE) {
                gLog.flush();
                xSemaphoreGive(gLogMutex);
            }
        }
    }
}

// ------------------------------------------------------------------ zumbador
void buzzerTask(void*) {
    ledcSetup(0, 2700, 8);
    ledcAttachPin(kBuzzerPin, 0);
    int8_t sev;
    for (;;) {
        if (xQueueReceive(gBuzzQ, &sev, portMAX_DELAY) != pdTRUE) continue;
        const int beeps = sev >= 4 ? 3 : 2;
        const int on = sev >= 4 ? 400 : 150;
        for (int rep = 0; rep < (sev >= 4 ? 2 : 1); ++rep) {
            for (int i = 0; i < beeps; ++i) {
                ledcWriteTone(0, 2700);
                vTaskDelay(pdMS_TO_TICKS(on));
                ledcWriteTone(0, 0);
                vTaskDelay(pdMS_TO_TICKS(150));
            }
            vTaskDelay(pdMS_TO_TICKS(600));
        }
    }
}

void printBanner() {
    Serial.println();
    Serial.println("=========================================");
    Serial.printf(" LogBox %s  (%s)%s\n", LB_FW_VERSION, LB_HW_REV,
#ifdef LB_SIM
                  "  [SIMULADOR]"
#else
                  ""
#endif
    );
    Serial.printf(" Equipo: %s\n", gDeviceId.c_str());
    Serial.printf(" Clave de emparejamiento BLE: %06u\n", static_cast<unsigned>(gCfg.blePasskey));
    Serial.printf(" ELM327: \"%s\" %s PIN %s\n", gCfg.elmName, gCfg.elmMac, gCfg.elmPin);
    Serial.println(" Comandos serie: k=clave i=estado d=buscar ELM s0..s6=escenario b=borrar vínculos r=reiniciar");
    Serial.println("=========================================");
}

void serialConsole() {
    if (!Serial.available()) return;
    String line = Serial.readStringUntil('\n');
    line.trim();
    if (line == "k" || line == "i") {
        printBanner();
        Serial.printf(" ELM listo=%d ECU despierta=%d protocolo=%u viaje=%d heap=%u log=%u B seq=%u\n", gElmReady.load(),
                      gEcuAwake.load(), gObd.protocol(), gTrip.inTrip(), static_cast<unsigned>(ESP.getFreeHeap()),
                      static_cast<unsigned>(gLog.bytesUsed()), static_cast<unsigned>(gSeq.load()));
        for (const auto& [id, raw] : gStore.snapshot()) {
            Serial.printf("   %-20s %g\n", kSignals[signalIndex(id)].key, raw * kSignals[signalIndex(id)].scale);
        }
    } else if (line.length() == 2 && line[0] == 's' && isdigit(line[1])) {
        gCfg.simScenario = line[1] - '0';
        gCfg.save();
        gSimChange = true;
        Serial.printf("escenario %u\n", gCfg.simScenario);
    } else if (line == "d") {
#ifndef LB_SIM
        gElm.scan();
#endif
    } else if (line == "b") {
        gBle.clearBonds();
        Serial.println("vínculos BLE borrados");
    } else if (line == "r") {
        esp_restart();
    }
}

}  // namespace

void setup() {
    Serial.begin(115200);
    delay(200);
    OtaManager::bootCheck();
    gCfg.load();
    gDeviceId = deviceId();

    Preferences p;
    p.begin("lbseq", false);
    gSeq = p.getUInt("seq", 0) + 100;  // salto para que seq siempre crezca tras un corte
    p.end();
    gNvsSeqWritten = gSeq;

    gLogMutex = xSemaphoreCreateMutex();
    gRulesMutex = xSemaphoreCreateMutex();
    gReadingQ = xQueueCreate(64, sizeof(Reading));
    gCmdQ = xQueueCreate(6, sizeof(RawCmd));
    gObdCmdQ = xQueueCreate(4, sizeof(ObdCmd));
    gFetchQ = xQueueCreate(2, sizeof(FetchReq));
    gBuzzQ = xQueueCreate(4, sizeof(int8_t));

    if (!LittleFS.begin(true, "/littlefs", 5, "spiffs")) Serial.println("[fs] LittleFS no disponible");
    gLog.begin();

    RuleConfig rc;
    rc.coolantCritC = gCfg.tempCritC;
    rc.coolantWarnC = gCfg.tempWarnC;
    rc.speedLimitKmh = gCfg.speedLimitKmh;
    gRules.setConfig(rc);

    const String name = "LogBox-" + gDeviceId.substring(3);
    gBle.begin(
        name, gCfg.blePasskey,
        [](const uint8_t* d, size_t n) {
            RawCmd raw{};
            raw.len = static_cast<uint16_t>(min(n, sizeof raw.data));
            memcpy(raw.data, d, raw.len);
            xQueueSend(gCmdQ, &raw, 0);
        },
        [](const uint8_t* d, size_t n) { gOta.write(d, n); });
#ifdef LB_SIM
    gElm.setScenario(static_cast<SimScenario>(gCfg.simScenario % kSimScenarioCount));
#else
    gElm.begin(gCfg, name);
#endif
    publishDeviceInfo();
    printBanner();

    char reason[48];
    snprintf(reason, sizeof reason, "%s;reset=%d", LB_FW_VERSION, static_cast<int>(esp_reset_reason()));
    emitEvent(logbox_v1_EventType_DEVICE_BOOT, logbox_v1_Severity_INFO, nullptr, reason);

    xTaskCreatePinnedToCore(obdTask, "obd", 8192, nullptr, 3, nullptr, 1);
    xTaskCreatePinnedToCore(logicTask, "logic", 8192, nullptr, 2, nullptr, 1);
    xTaskCreatePinnedToCore(bleTask, "ble", 6144, nullptr, 2, nullptr, 0);
    xTaskCreatePinnedToCore(storageTask, "storage", 6144, nullptr, 1, nullptr, 1);
    xTaskCreatePinnedToCore(buzzerTask, "buzzer", 2048, nullptr, 1, nullptr, 1);
}

void loop() {
    serialConsole();
    delay(50);
}
