// Generado por tools/codegen/gen.py desde contract/. NO EDITAR.
// ignore_for_file: public_member_api_docs

enum RuleKind { sustained, event, windowStats, warmup, restVoltage, crank, dtcNew, maintenance, server }

class RuleDef {
  const RuleDef({
    required this.id,
    required this.kind,
    required this.severity,
    required this.system,
    required this.where,
    required this.params,
    required this.titleEs,
    required this.meaningEs,
    required this.actionEs,
    required this.canDrive,
  });
  final String id;
  final RuleKind kind;

  /// 0 INFO … 4 CRITICAL; -1 = según la base de códigos.
  final int severity;
  final String system;
  final List<String> where;
  final Map<String, num> params;
  final String titleEs;
  final String meaningEs;
  final String actionEs;
  final String canDrive;
  num p(String key) => params[key]!;
}

const Map<String, RuleDef> kRules = <String, RuleDef>{
  'R-001': RuleDef(
    id: 'R-001',
    kind: RuleKind.sustained,
    severity: 4,
    system: 'cooling',
    where: <String>['firmware', 'app'],
    params: <String, num>{'coolant_min_c': 105, 'hold_s': 10},
    titleEs: 'Recalentamiento del motor',
    meaningEs: 'El refrigerante está a {coolant_c} °C. El motor puede dañarse gravemente.',
    actionEs: 'Detente en un lugar seguro, apaga el motor y no abras el depósito del refrigerante en caliente.',
    canDrive: 'no',
  ),
  'R-002': RuleDef(
    id: 'R-002',
    kind: RuleKind.sustained,
    severity: 3,
    system: 'cooling',
    where: <String>['firmware', 'app'],
    params: <String, num>{'coolant_min_c': 100, 'hold_s': 30},
    titleEs: 'Temperatura del motor alta',
    meaningEs: 'El refrigerante está a {coolant_c} °C, por encima de lo normal.',
    actionEs: 'Apaga el aire acondicionado, conduce suave y revisa el nivel de refrigerante y el ventilador cuando el motor se enfríe.',
    canDrive: 'caution',
  ),
  'R-003': RuleDef(
    id: 'R-003',
    kind: RuleKind.sustained,
    severity: 4,
    system: 'electrical',
    where: <String>['firmware', 'app'],
    params: <String, num>{'battery_max_v': 13.0, 'engine_running_min_s': 60, 'hold_s': 30},
    titleEs: 'El alternador no carga',
    meaningEs: 'La batería no está recibiendo carga ({battery_v} V con el motor encendido).',
    actionEs: 'Puedes llegar a destino, pero evita apagar el motor lejos de casa y revisa el alternador y su correa hoy mismo.',
    canDrive: 'caution',
  ),
  'R-004': RuleDef(
    id: 'R-004',
    kind: RuleKind.sustained,
    severity: 3,
    system: 'electrical',
    where: <String>['firmware', 'app'],
    params: <String, num>{'battery_min_v': 15.0, 'hold_s': 10},
    titleEs: 'Sobretensión de carga',
    meaningEs: 'El sistema de carga entrega {battery_v} V, demasiado alto para la batería.',
    actionEs: 'Revisa el regulador del alternador pronto; la sobrecarga daña la batería y la electrónica.',
    canDrive: 'caution',
  ),
  'R-005': RuleDef(
    id: 'R-005',
    kind: RuleKind.restVoltage,
    severity: 2,
    system: 'electrical',
    where: <String>['app'],
    params: <String, num>{'rest_min_s': 1800, 'battery_max_v': 12.2, 'high_below_v': 11.8},
    titleEs: 'Batería baja en reposo',
    meaningEs:
        'Tras estar parado, la batería marcaba {battery_v} V. Una batería sana en reposo está por encima de 12,4 V.',
    actionEs: 'Haz revisar la batería y los bornes; si tiene más de 3 años, considera cambiarla.',
    canDrive: 'yes',
  ),
  'R-006': RuleDef(
    id: 'R-006',
    kind: RuleKind.crank,
    severity: 2,
    system: 'electrical',
    where: <String>['app'],
    params: <String, num>{'crank_min_v': 9.6, 'drop_v': 0.5, 'history': 30},
    titleEs: 'Arranque débil',
    meaningEs: 'Al arrancar, la tensión bajó a {crank_v} V.',
    actionEs: 'La batería o el motor de arranque se están desgastando; haz una prueba de carga de batería.',
    canDrive: 'yes',
  ),
  'R-007': RuleDef(
    id: 'R-007',
    kind: RuleKind.sustained,
    severity: 3,
    system: 'engine',
    where: <String>['firmware', 'app'],
    params: <String, num>{'hold_s': 0},
    titleEs: 'Testigo de check engine encendido',
    meaningEs: 'La computadora del motor detectó una falla y encendió el testigo.',
    actionEs: 'Lee los códigos de avería en la pestaña Averías para saber qué la causó.',
    canDrive: 'caution',
  ),
  'R-008': RuleDef(
    id: 'R-008',
    kind: RuleKind.dtcNew,
    severity: -1,
    system: 'engine',
    where: <String>['firmware', 'app'],
    params: <String, num>{},
    titleEs: 'Código de avería nuevo',
    meaningEs: 'Apareció el código {code}: {code_title}.',
    actionEs: 'Abre el código para ver qué significa y qué hacer.',
    canDrive: 'caution',
  ),
  'R-009': RuleDef(
    id: 'R-009',
    kind: RuleKind.sustained,
    severity: 2,
    system: 'engine',
    where: <String>['app'],
    params: <String, num>{'ltft_min_pct': 10, 'total_min_pct': 15, 'hold_s': 300},
    titleEs: 'Mezcla pobre sostenida',
    meaningEs: 'La computadora está añadiendo combustible de más para compensar ({ltft_b1_pct} % a largo plazo). Suele indicar entrada de aire o poca presión de combustible.',
    actionEs: 'Revisa fugas de vacío, el filtro de aire y el sensor MAF; si sigue, mide la presión de combustible.',
    canDrive: 'yes',
  ),
  'R-010': RuleDef(
    id: 'R-010',
    kind: RuleKind.sustained,
    severity: 2,
    system: 'engine',
    where: <String>['app'],
    params: <String, num>{'ltft_max_pct': -10, 'total_max_pct': -15, 'hold_s': 300},
    titleEs: 'Mezcla rica sostenida',
    meaningEs: 'La computadora está quitando combustible para compensar ({ltft_b1_pct} % a largo plazo).',
    actionEs: 'Revisa inyectores que gotean, el regulador de presión y la sonda lambda.',
    canDrive: 'yes',
  ),
  'R-011': RuleDef(
    id: 'R-011',
    kind: RuleKind.server,
    severity: 2,
    system: 'engine',
    where: <String>[],
    params: <String, num>{'idle_vs_cruise_points': 8},
    titleEs: 'Posible fuga de vacío',
    meaningEs: 'La corrección de mezcla en ralentí es mucho mayor que en crucero.',
    actionEs: 'Revisa mangueras de vacío y juntas del colector de admisión.',
    canDrive: 'yes',
  ),
  'R-012': RuleDef(
    id: 'R-012',
    kind: RuleKind.windowStats,
    severity: 2,
    system: 'emissions',
    where: <String>['app'],
    params: <String, num>{'o2_std_max_v': 0.05, 'min_samples': 30},
    titleEs: 'Sonda lambda delantera lenta',
    meaningEs: 'La sonda delantera casi no oscila en crucero; puede estar envejecida.',
    actionEs: 'Haz revisar la sonda lambda delantera; una sonda lenta sube el consumo.',
    canDrive: 'yes',
  ),
  'R-013': RuleDef(
    id: 'R-013',
    kind: RuleKind.windowStats,
    severity: 2,
    system: 'emissions',
    where: <String>['app'],
    params: <String, num>{'ratio_min': 0.7, 'min_samples': 30},
    titleEs: 'Catalizador posiblemente agotado',
    meaningEs: 'La sonda trasera copia a la delantera; el catalizador ya no limpia bien los gases.',
    actionEs: 'Haz revisar el catalizador antes de la revisión de emisiones.',
    canDrive: 'yes',
  ),
  'R-014': RuleDef(
    id: 'R-014',
    kind: RuleKind.warmup,
    severity: 2,
    system: 'cooling',
    where: <String>['app'],
    params: <String, num>{'running_s': 900, 'warm_c': 75},
    titleEs: 'Termostato abierto',
    meaningEs: 'El motor lleva 15 minutos en marcha sin llegar a su temperatura de trabajo.',
    actionEs: 'Probablemente el termostato está pegado abierto; cambiarlo es barato y baja el consumo.',
    canDrive: 'yes',
  ),
  'R-015': RuleDef(
    id: 'R-015',
    kind: RuleKind.sustained,
    severity: 1,
    system: 'engine',
    where: <String>['app'],
    params: <String, num>{'coolant_min_c': 80, 'rpm_min': 1000, 'hold_s': 30},
    titleEs: 'Ralentí alto',
    meaningEs: 'Con el motor caliente y el carro parado, las revoluciones están en {rpm} rpm.',
    actionEs: 'Revisa la válvula de control de ralentí y el cuerpo de aceleración.',
    canDrive: 'yes',
  ),
  'R-016': RuleDef(
    id: 'R-016',
    kind: RuleKind.windowStats,
    severity: 1,
    system: 'engine',
    where: <String>['app'],
    params: <String, num>{'rpm_std_min': 80, 'window_s': 60},
    titleEs: 'Ralentí inestable',
    meaningEs: 'Las revoluciones en ralentí suben y bajan más de lo normal.',
    actionEs: 'Revisa bujías, cables y fugas de vacío.',
    canDrive: 'yes',
  ),
  'R-017': RuleDef(
    id: 'R-017',
    kind: RuleKind.event,
    severity: 0,
    system: 'driving',
    where: <String>['firmware', 'app'],
    params: <String, num>{'speed_limit_kmh': 100, 'cooldown_s': 60},
    titleEs: 'Exceso de velocidad',
    meaningEs: 'Superaste el límite configurado ({speed_kmh} km/h).',
    actionEs: 'Reduce la velocidad.',
    canDrive: 'yes',
  ),
  'R-018': RuleDef(
    id: 'R-018',
    kind: RuleKind.event,
    severity: 1,
    system: 'driving',
    where: <String>['firmware', 'app'],
    params: <String, num>{'coolant_max_c': 60, 'rpm_min': 3500, 'cooldown_s': 30},
    titleEs: 'Acelerón en frío',
    meaningEs: 'Subiste a {rpm} rpm con el motor frío ({coolant_c} °C).',
    actionEs: 'Espera a que el motor se caliente antes de exigirle; así dura más.',
    canDrive: 'yes',
  ),
  'R-019': RuleDef(
    id: 'R-019',
    kind: RuleKind.sustained,
    severity: 1,
    system: 'driving',
    where: <String>['firmware', 'app'],
    params: <String, num>{'hold_s': 600},
    titleEs: 'Ralentí prolongado',
    meaningEs: 'Llevas más de 10 minutos parado con el motor encendido.',
    actionEs: 'Apaga el motor si vas a seguir esperando; el ralentí gasta combustible.',
    canDrive: 'yes',
  ),
  'R-020': RuleDef(
    id: 'R-020',
    kind: RuleKind.maintenance,
    severity: 2,
    system: 'maintenance',
    where: <String>['app'],
    params: <String, num>{},
    titleEs: 'Cambio de aceite',
    meaningEs: 'El cambio de aceite está vencido o por vencer.',
    actionEs: 'Agenda el cambio de aceite y filtro.',
    canDrive: 'yes',
  ),
  'R-021': RuleDef(
    id: 'R-021',
    kind: RuleKind.maintenance,
    severity: 1,
    system: 'maintenance',
    where: <String>['app'],
    params: <String, num>{},
    titleEs: 'Mantenimiento pendiente',
    meaningEs: 'Una tarea de mantenimiento está vencida o por vencer.',
    actionEs: 'Revisa la pestaña Mantenimiento.',
    canDrive: 'yes',
  ),
};

abstract final class RuleDefaults {
  static const num closeFactor = 2;
  static const num engineOnRpm = 400;
  static const num warmC = 75;
  static const num closedLoopCode = 2;
  static const num cruiseMinKmh = 40;
  static const num cruiseMaxKmh = 80;
  static const num dedupeNotifyS = 900;
}

class HealthSystemDef {
  const HealthSystemDef(this.key, this.weight, this.nameEs, this.rules);
  final String key;
  final int weight;
  final String nameEs;
  final List<String> rules;
}

const List<HealthSystemDef> kHealthSystems = <HealthSystemDef>[
  HealthSystemDef('engine', 25, 'Motor y combustión', <String>[
    'R-007',
    'R-008',
    'R-009',
    'R-010',
    'R-011',
    'R-015',
    'R-016',
    'R-022',
    'R-024',
  ]),
  HealthSystemDef('cooling', 20, 'Refrigeración', <String>['R-001', 'R-002', 'R-014', 'R-023']),
  HealthSystemDef('electrical', 20, 'Eléctrico', <String>['R-003', 'R-004', 'R-005', 'R-006']),
  HealthSystemDef('emissions', 15, 'Emisiones', <String>['R-012', 'R-013']),
  HealthSystemDef('maintenance', 20, 'Mantenimiento', <String>['R-020', 'R-021']),
];

const Map<int, double> kHealthPenalty = <int, double>{1: 0.1, 2: 0.3, 3: 0.6, 4: 1.0};
const int kHealthCriticalCap = 40;

abstract final class DrivingScoreDefs {
  static const double wHarshAccel = 4.0;
  static const double wHarshBrake = 5.0;
  static const double wColdHighRpm = 3.0;
  static const double wOverspeedMin = 1.0;
  static const double wIdleMinOver3 = 0.5;
  static const double minDistanceKm = 5.0;
  static const double harshAccelKmhps = 10.0;
  static const double harshBrakeKmhps = -12.0;
  static const double eventGapS = 3.0;
  static const double idleFreeS = 180.0;
}

abstract final class FuelDefs {
  static const double afr = 14.7;
  static const double densityGPerL = 745.0;
  static const double calibrationAlpha = 0.3;
}

abstract final class TripDefs {
  static const double startRpm = 400.0;
  static const double endStoppedS = 60.0;
}
