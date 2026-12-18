// Generado por tools/codegen/gen.py desde contract/. NO EDITAR.
#pragma once
#include <cstdint>

namespace lb {

constexpr uint32_t kSchemaVersion = 1;

struct SignalDef {
    uint16_t id;
    const char* key;
    int16_t pid;        // -1 si no es un PID del modo 01
    uint8_t bytes;      // bytes de datos esperados
    double scale;
    uint8_t every;      // 1 alta, 2 media, 5 baja, 0 no se consulta
};

namespace sig {
constexpr uint16_t RPM = 1;
constexpr uint16_t SPEED_KMH = 2;
constexpr uint16_t COOLANT_C = 3;
constexpr uint16_t LOAD_PCT = 4;
constexpr uint16_t THROTTLE_PCT = 5;
constexpr uint16_t IAT_C = 6;
constexpr uint16_t MAF_GPS = 7;
constexpr uint16_t STFT_B1_PCT = 8;
constexpr uint16_t LTFT_B1_PCT = 9;
constexpr uint16_t TIMING_DEG = 10;
constexpr uint16_t O2_B1S1_V = 11;
constexpr uint16_t O2_B1S2_V = 12;
constexpr uint16_t MAP_KPA = 13;
constexpr uint16_t FUEL_LEVEL_PCT = 14;
constexpr uint16_t MIL_ON = 15;
constexpr uint16_t DTC_COUNT = 16;
constexpr uint16_t BATTERY_V = 17;
constexpr uint16_t RUN_TIME_S = 18;
constexpr uint16_t DIST_SINCE_CLEAR_KM = 19;
constexpr uint16_t BARO_KPA = 20;
constexpr uint16_t FUEL_SYS_STATUS = 21;
constexpr uint16_t LAT = 100;
constexpr uint16_t LON = 101;
constexpr uint16_t GPS_SPEED_KMH = 102;
constexpr uint16_t HEADING_DEG = 103;
constexpr uint16_t GPS_ACC_M = 104;
constexpr uint16_t ALT_M = 105;
constexpr uint16_t FUEL_RATE_LPH = 200;
constexpr uint16_t ODOMETER_KM = 201;
constexpr uint16_t ACCEL_KMHPS = 202;
constexpr uint16_t ACC_X_MG = 300;
constexpr uint16_t ACC_Y_MG = 301;
constexpr uint16_t ACC_Z_MG = 302;
}  // namespace sig

constexpr SignalDef kSignals[] = {
    {1, "rpm", 12, 2, 1, 1},
    {2, "speed_kmh", 13, 1, 1, 1},
    {3, "coolant_c", 5, 1, 1, 2},
    {4, "load_pct", 4, 1, 1, 1},
    {5, "throttle_pct", 17, 1, 1, 1},
    {6, "iat_c", 15, 1, 1, 5},
    {7, "maf_gps", 16, 2, 0.01, 1},
    {8, "stft_b1_pct", 6, 1, 0.1, 2},
    {9, "ltft_b1_pct", 7, 1, 0.1, 5},
    {10, "timing_deg", 14, 1, 0.1, 2},
    {11, "o2_b1s1_v", 20, 2, 0.001, 2},
    {12, "o2_b1s2_v", 21, 2, 0.001, 5},
    {13, "map_kpa", 11, 1, 1, 1},
    {14, "fuel_level_pct", 47, 1, 1, 5},
    {15, "mil_on", 1, 4, 1, 5},
    {16, "dtc_count", 1, 4, 1, 5},
    {17, "battery_v", -1, 0, 0.01, 2},
    {18, "run_time_s", 31, 2, 1, 5},
    {19, "dist_since_clear_km", 49, 2, 1, 5},
    {20, "baro_kpa", 51, 1, 1, 5},
    {21, "fuel_sys_status", 3, 2, 1, 5},
    {100, "lat", -1, 0, 1e-07, 0},
    {101, "lon", -1, 0, 1e-07, 0},
    {102, "gps_speed_kmh", -1, 0, 0.1, 0},
    {103, "heading_deg", -1, 0, 1, 0},
    {104, "gps_acc_m", -1, 0, 0.1, 0},
    {105, "alt_m", -1, 0, 1, 0},
    {200, "fuel_rate_lph", -1, 0, 0.01, 1},
    {201, "odometer_km", -1, 0, 0.1, 0},
    {202, "accel_kmhps", -1, 0, 0.1, 1},
    {300, "acc_x_mg", -1, 0, 1, 1},
    {301, "acc_y_mg", -1, 0, 1, 1},
    {302, "acc_z_mg", -1, 0, 1, 1},
};
constexpr size_t kSignalCount = 33;

constexpr uint16_t kEngineOffSignals[] = {1, 3, 15, 16, 17};

namespace rules {
constexpr double closeFactor = 2;
constexpr double engineOnRpm = 400;
constexpr double warmC = 75;
constexpr double closedLoopCode = 2;
constexpr double cruiseMinKmh = 40;
constexpr double cruiseMaxKmh = 80;
constexpr double dedupeNotifyS = 900;
// R-001 Recalentamiento del motor
constexpr int8_t R001_severity = 4;
constexpr double R001_coolant_min_c = 105;
constexpr double R001_hold_s = 10;
// R-002 Temperatura del motor alta
constexpr int8_t R002_severity = 3;
constexpr double R002_coolant_min_c = 100;
constexpr double R002_hold_s = 30;
// R-003 El alternador no carga
constexpr int8_t R003_severity = 4;
constexpr double R003_battery_max_v = 13.0;
constexpr double R003_engine_running_min_s = 60;
constexpr double R003_hold_s = 30;
// R-004 Sobretensión de carga
constexpr int8_t R004_severity = 3;
constexpr double R004_battery_min_v = 15.0;
constexpr double R004_hold_s = 10;
// R-007 Testigo de check engine encendido
constexpr int8_t R007_severity = 3;
constexpr double R007_hold_s = 0;
// R-008 Código de avería nuevo
constexpr int8_t R008_severity = -1;
// R-017 Exceso de velocidad
constexpr int8_t R017_severity = 0;
constexpr double R017_speed_limit_kmh = 100;
constexpr double R017_cooldown_s = 60;
// R-018 Acelerón en frío
constexpr int8_t R018_severity = 1;
constexpr double R018_coolant_max_c = 60;
constexpr double R018_rpm_min = 3500;
constexpr double R018_cooldown_s = 30;
// R-019 Ralentí prolongado
constexpr int8_t R019_severity = 1;
constexpr double R019_hold_s = 600;
constexpr double harshAccelKmhps = 10;
constexpr double harshBrakeKmhps = -12;
constexpr double eventGapS = 3;
constexpr double idleFreeS = 180;
constexpr double tripStartRpm = 400;
constexpr double tripEndStoppedS = 60;
}  // namespace rules

}  // namespace lb
