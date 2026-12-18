// Generado por tools/codegen/gen.py desde contract/. NO EDITAR.
// ignore_for_file: public_member_api_docs

/// Prioridad de muestreo de una señal (§7.1).
enum SignalPriority { high, medium, low, event, trip }

class SignalDef {
  const SignalDef({
    required this.id,
    required this.key,
    required this.nameEs,
    required this.unit,
    required this.scale,
    required this.priority,
    this.pid,
  });
  final int id;
  final String key;
  final String nameEs;
  final String unit;
  final double scale;
  final SignalPriority priority;
  final int? pid;
  double real(int raw) => raw * scale;
}

const int kSchemaVersion = 1;

abstract final class Sig {
  static const int rpm = 1;
  static const int speedKmh = 2;
  static const int coolantC = 3;
  static const int loadPct = 4;
  static const int throttlePct = 5;
  static const int iatC = 6;
  static const int mafGps = 7;
  static const int stftB1Pct = 8;
  static const int ltftB1Pct = 9;
  static const int timingDeg = 10;
  static const int o2B1s1V = 11;
  static const int o2B1s2V = 12;
  static const int mapKpa = 13;
  static const int fuelLevelPct = 14;
  static const int milOn = 15;
  static const int dtcCount = 16;
  static const int batteryV = 17;
  static const int runTimeS = 18;
  static const int distSinceClearKm = 19;
  static const int baroKpa = 20;
  static const int fuelSysStatus = 21;
  static const int lat = 100;
  static const int lon = 101;
  static const int gpsSpeedKmh = 102;
  static const int headingDeg = 103;
  static const int gpsAccM = 104;
  static const int altM = 105;
  static const int fuelRateLph = 200;
  static const int odometerKm = 201;
  static const int accelKmhps = 202;
  static const int accXMg = 300;
  static const int accYMg = 301;
  static const int accZMg = 302;
}

const List<SignalDef> kSignals = <SignalDef>[
  SignalDef(
    id: 1,
    key: 'rpm',
    nameEs: 'Revoluciones del motor',
    unit: 'rpm',
    scale: 1.0,
    priority: SignalPriority.high,
    pid: 12,
  ),
  SignalDef(
    id: 2,
    key: 'speed_kmh',
    nameEs: 'Velocidad',
    unit: 'km/h',
    scale: 1.0,
    priority: SignalPriority.high,
    pid: 13,
  ),
  SignalDef(
    id: 3,
    key: 'coolant_c',
    nameEs: 'Temperatura del refrigerante',
    unit: '°C',
    scale: 1.0,
    priority: SignalPriority.medium,
    pid: 5,
  ),
  SignalDef(
    id: 4,
    key: 'load_pct',
    nameEs: 'Carga calculada del motor',
    unit: '%',
    scale: 1.0,
    priority: SignalPriority.high,
    pid: 4,
  ),
  SignalDef(
    id: 5,
    key: 'throttle_pct',
    nameEs: 'Posición del acelerador',
    unit: '%',
    scale: 1.0,
    priority: SignalPriority.high,
    pid: 17,
  ),
  SignalDef(
    id: 6,
    key: 'iat_c',
    nameEs: 'Temperatura de admisión',
    unit: '°C',
    scale: 1.0,
    priority: SignalPriority.low,
    pid: 15,
  ),
  SignalDef(
    id: 7,
    key: 'maf_gps',
    nameEs: 'Caudal de aire',
    unit: 'g/s',
    scale: 0.01,
    priority: SignalPriority.high,
    pid: 16,
  ),
  SignalDef(
    id: 8,
    key: 'stft_b1_pct',
    nameEs: 'Corrección de mezcla corta, banco 1',
    unit: '%',
    scale: 0.1,
    priority: SignalPriority.medium,
    pid: 6,
  ),
  SignalDef(
    id: 9,
    key: 'ltft_b1_pct',
    nameEs: 'Corrección de mezcla larga, banco 1',
    unit: '%',
    scale: 0.1,
    priority: SignalPriority.low,
    pid: 7,
  ),
  SignalDef(
    id: 10,
    key: 'timing_deg',
    nameEs: 'Avance de encendido',
    unit: '°',
    scale: 0.1,
    priority: SignalPriority.medium,
    pid: 14,
  ),
  SignalDef(
    id: 11,
    key: 'o2_b1s1_v',
    nameEs: 'Sonda lambda delantera',
    unit: 'V',
    scale: 0.001,
    priority: SignalPriority.medium,
    pid: 20,
  ),
  SignalDef(
    id: 12,
    key: 'o2_b1s2_v',
    nameEs: 'Sonda lambda trasera',
    unit: 'V',
    scale: 0.001,
    priority: SignalPriority.low,
    pid: 21,
  ),
  SignalDef(
    id: 13,
    key: 'map_kpa',
    nameEs: 'Presión del colector',
    unit: 'kPa',
    scale: 1.0,
    priority: SignalPriority.high,
    pid: 11,
  ),
  SignalDef(
    id: 14,
    key: 'fuel_level_pct',
    nameEs: 'Nivel de combustible',
    unit: '%',
    scale: 1.0,
    priority: SignalPriority.low,
    pid: 47,
  ),
  SignalDef(
    id: 15,
    key: 'mil_on',
    nameEs: 'Testigo check engine',
    unit: '0/1',
    scale: 1.0,
    priority: SignalPriority.low,
    pid: 1,
  ),
  SignalDef(
    id: 16,
    key: 'dtc_count',
    nameEs: 'Códigos guardados',
    unit: 'n',
    scale: 1.0,
    priority: SignalPriority.low,
    pid: 1,
  ),
  SignalDef(
    id: 17,
    key: 'battery_v',
    nameEs: 'Tensión de batería',
    unit: 'V',
    scale: 0.01,
    priority: SignalPriority.medium,
  ),
  SignalDef(
    id: 18,
    key: 'run_time_s',
    nameEs: 'Tiempo desde el arranque',
    unit: 's',
    scale: 1.0,
    priority: SignalPriority.low,
    pid: 31,
  ),
  SignalDef(
    id: 19,
    key: 'dist_since_clear_km',
    nameEs: 'Distancia desde el último borrado',
    unit: 'km',
    scale: 1.0,
    priority: SignalPriority.low,
    pid: 49,
  ),
  SignalDef(
    id: 20,
    key: 'baro_kpa',
    nameEs: 'Presión barométrica',
    unit: 'kPa',
    scale: 1.0,
    priority: SignalPriority.low,
    pid: 51,
  ),
  SignalDef(
    id: 21,
    key: 'fuel_sys_status',
    nameEs: 'Estado del sistema de combustible',
    unit: 'code',
    scale: 1.0,
    priority: SignalPriority.low,
    pid: 3,
  ),
  SignalDef(id: 100, key: 'lat', nameEs: 'Latitud', unit: '°', scale: 1e-07, priority: SignalPriority.event),
  SignalDef(id: 101, key: 'lon', nameEs: 'Longitud', unit: '°', scale: 1e-07, priority: SignalPriority.event),
  SignalDef(
    id: 102,
    key: 'gps_speed_kmh',
    nameEs: 'Velocidad GPS',
    unit: 'km/h',
    scale: 0.1,
    priority: SignalPriority.event,
  ),
  SignalDef(id: 103, key: 'heading_deg', nameEs: 'Rumbo', unit: '°', scale: 1.0, priority: SignalPriority.event),
  SignalDef(
    id: 104,
    key: 'gps_acc_m',
    nameEs: 'Precisión horizontal',
    unit: 'm',
    scale: 0.1,
    priority: SignalPriority.event,
  ),
  SignalDef(id: 105, key: 'alt_m', nameEs: 'Altitud', unit: 'm', scale: 1.0, priority: SignalPriority.event),
  SignalDef(
    id: 200,
    key: 'fuel_rate_lph',
    nameEs: 'Consumo instantáneo',
    unit: 'L/h',
    scale: 0.01,
    priority: SignalPriority.high,
  ),
  SignalDef(
    id: 201,
    key: 'odometer_km',
    nameEs: 'Odómetro estimado',
    unit: 'km',
    scale: 0.1,
    priority: SignalPriority.trip,
  ),
  SignalDef(
    id: 202,
    key: 'accel_kmhps',
    nameEs: 'Aceleración longitudinal',
    unit: 'km/h/s',
    scale: 0.1,
    priority: SignalPriority.high,
  ),
  SignalDef(
    id: 300,
    key: 'acc_x_mg',
    nameEs: 'Aceleración IMU X',
    unit: 'mg',
    scale: 1.0,
    priority: SignalPriority.high,
  ),
  SignalDef(
    id: 301,
    key: 'acc_y_mg',
    nameEs: 'Aceleración IMU Y',
    unit: 'mg',
    scale: 1.0,
    priority: SignalPriority.high,
  ),
  SignalDef(
    id: 302,
    key: 'acc_z_mg',
    nameEs: 'Aceleración IMU Z',
    unit: 'mg',
    scale: 1.0,
    priority: SignalPriority.high,
  ),
];

final Map<int, SignalDef> kSignalsById = <int, SignalDef>{for (final s in kSignals) s.id: s};
final Map<String, SignalDef> kSignalsByKey = <String, SignalDef>{for (final s in kSignals) s.key: s};
