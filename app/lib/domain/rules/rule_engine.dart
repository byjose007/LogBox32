import 'dart:math' as math;

import 'package:logbox/contract/rules.g.dart';
import 'package:logbox/contract/signals.g.dart';

/// Estado que produce una regla al evaluarse.
enum RuleState { open, closed, event }

class RuleTransition {
  const RuleTransition(this.ruleId, this.state, this.t);
  final String ruleId;
  final RuleState state;
  final double t;

  @override
  String toString() => '$ruleId@$t:${state.name}';
}

/// Histéresis común (§12.1): abre tras `hold` segundos cumpliéndose y cierra tras `hold × factor` sin cumplirse.
class Hysteresis {
  Hysteresis(this.hold, [this.factor = 2]);
  final double hold;
  final double factor;
  bool isOpen = false;
  double? _trueSince;
  double? _falseSince;

  /// +1 al abrir, -1 al cerrar, 0 sin cambio.
  int update(double t, {required bool cond}) {
    if (cond) {
      _falseSince = null;
      _trueSince ??= t;
      if (!isOpen && t - _trueSince! >= hold) {
        isOpen = true;
        return 1;
      }
    } else {
      _trueSince = null;
      _falseSince ??= t;
      if (isOpen && t - _falseSince! >= hold * factor) {
        isOpen = false;
        return -1;
      }
    }
    return 0;
  }
}

class _Edge {
  _Edge(this.cooldown);
  final double cooldown;
  bool _prev = false;
  double? _last;

  bool update(double t, {required bool cond}) {
    var fire = false;
    if (cond && !_prev && (_last == null || t - _last! >= cooldown)) {
      _last = t;
      fire = true;
    }
    _prev = cond;
    return fire;
  }
}

double _pstdev(Iterable<double> xs) {
  final list = xs.toList();
  if (list.isEmpty) return 0;
  final mean = list.reduce((a, b) => a + b) / list.length;
  final v = list.map((x) => (x - mean) * (x - mean)).reduce((a, b) => a + b) / list.length;
  return math.sqrt(v);
}

/// Umbrales ajustables por el usuario (Ajustes).
class RuleOverrides {
  const RuleOverrides({this.coolantCritC, this.coolantWarnC, this.speedLimitKmh});
  final double? coolantCritC;
  final double? coolantWarnC;
  final double? speedLimitKmh;
}

/// Motor de reglas de tiempo real de la app (contract/rules.yaml, «where: app»).
/// Misma semántica que tools/codegen/reference.py y el firmware; verificado con contract/tests/rules.
class RuleEngine {
  RuleEngine({this.overrides = const RuleOverrides()});

  RuleOverrides overrides;
  final Map<String, double> values = <String, double>{};
  double? _engineOnSince;
  double _maxCoolantSinceOn = -1000;
  final Map<String, Hysteresis> _hyst = <String, Hysteresis>{};
  final Map<String, _Edge> _edges = <String, _Edge>{};
  final Map<String, bool> _windowOpen = <String, bool>{};
  final List<Map<String, double>> _o2Window = <Map<String, double>>[];
  final List<(double, double)> _idleWindow = <(double, double)>[];

  static const List<String> sustainedRules = <String>[
    'R-001',
    'R-002',
    'R-003',
    'R-004',
    'R-007',
    'R-009',
    'R-010',
    'R-015',
    'R-019',
  ];

  Hysteresis _h(String id) => _hyst.putIfAbsent(
    id,
    () => Hysteresis((kRules[id]!.params['hold_s'] ?? 0).toDouble(), RuleDefaults.closeFactor.toDouble()),
  );
  _Edge _e(String id) => _edges.putIfAbsent(id, () => _Edge(kRules[id]!.p('cooldown_s').toDouble()));
  num _p(String id, String k) => kRules[id]!.p(k);

  /// Reglas abiertas ahora.
  Set<String> get openRules => <String>{
    for (final e in _hyst.entries)
      if (e.value.isOpen) e.key,
    for (final e in _windowOpen.entries)
      if (e.value) e.key,
  };

  double? v(String key) => values[key];

  /// Evalúa con una muestra (claves de signals.yaml en unidades reales) en el instante `t` (segundos).
  List<RuleTransition> step(double t, Map<String, double> sample) {
    values.addAll(sample);
    final rpm = v('rpm');
    final running = rpm != null && rpm > RuleDefaults.engineOnRpm;
    if (running) {
      if (_engineOnSince == null) {
        _engineOnSince = t;
        _maxCoolantSinceOn = -1000;
      }
    } else {
      _engineOnSince = null;
    }
    final coolant = v('coolant_c');
    if (running && coolant != null) _maxCoolantSinceOn = math.max(_maxCoolantSinceOn, coolant);
    final runningS = _engineOnSince != null ? t - _engineOnSince! : 0.0;
    final speed = v('speed_kmh');
    final stopped = speed != null && speed == 0;
    final warm = coolant != null && coolant > RuleDefaults.warmC;
    final closedLoop = v('fuel_sys_status') == RuleDefaults.closedLoopCode;
    final battery = v('battery_v');
    final ltft = v('ltft_b1_pct');
    final stft = v('stft_b1_pct');
    final out = <RuleTransition>[];

    void sustained(String id, {required bool cond}) {
      final r = _h(id).update(t, cond: cond);
      if (r != 0) out.add(RuleTransition(id, r > 0 ? RuleState.open : RuleState.closed, t));
    }

    void event(String id, {required bool cond}) {
      if (_e(id).update(t, cond: cond)) out.add(RuleTransition(id, RuleState.event, t));
    }

    void window(String id, {required bool cond}) {
      final was = _windowOpen[id] ?? false;
      if (cond != was) {
        _windowOpen[id] = cond;
        out.add(RuleTransition(id, cond ? RuleState.open : RuleState.closed, t));
      }
    }

    final crit = overrides.coolantCritC ?? _p('R-001', 'coolant_min_c').toDouble();
    final warn = overrides.coolantWarnC ?? _p('R-002', 'coolant_min_c').toDouble();
    sustained('R-001', cond: coolant != null && coolant >= crit);
    sustained('R-002', cond: coolant != null && coolant >= warn);
    sustained(
      'R-003',
      cond:
          running &&
          runningS > _p('R-003', 'engine_running_min_s') &&
          battery != null &&
          battery < _p('R-003', 'battery_max_v'),
    );
    sustained('R-004', cond: battery != null && battery > _p('R-004', 'battery_min_v'));
    sustained('R-007', cond: v('mil_on') == 1);
    final fuelOk = running && warm && closedLoop && ltft != null && stft != null;
    sustained(
      'R-009',
      cond: fuelOk && (ltft > _p('R-009', 'ltft_min_pct') || ltft + stft > _p('R-009', 'total_min_pct')),
    );
    sustained(
      'R-010',
      cond: fuelOk && (ltft < _p('R-010', 'ltft_max_pct') || ltft + stft < _p('R-010', 'total_max_pct')),
    );
    sustained(
      'R-015',
      cond:
          running &&
          stopped &&
          coolant != null &&
          coolant > _p('R-015', 'coolant_min_c') &&
          rpm > _p('R-015', 'rpm_min'),
    );
    sustained('R-019', cond: running && stopped);

    // R-014: calentamiento.
    if (_windowOpen['R-014'] ?? false) {
      if (coolant != null && coolant >= _p('R-014', 'warm_c')) window('R-014', cond: false);
    } else if (running && runningS >= _p('R-014', 'running_s') && _maxCoolantSinceOn < _p('R-014', 'warm_c')) {
      window('R-014', cond: true);
    }

    // R-012 / R-013: últimas N muestras de crucero caliente en lazo cerrado.
    final cruise =
        running &&
        warm &&
        closedLoop &&
        speed != null &&
        speed >= RuleDefaults.cruiseMinKmh &&
        speed <= RuleDefaults.cruiseMaxKmh;
    if (cruise && v('o2_b1s1_v') != null) {
      _o2Window.add(Map<String, double>.of(values));
      final n = _p('R-012', 'min_samples').toInt();
      if (_o2Window.length > n) _o2Window.removeRange(0, _o2Window.length - n);
      if (_o2Window.length >= n) {
        final s1 = _pstdev(_o2Window.map((m) => m['o2_b1s1_v']!));
        window('R-012', cond: s1 < _p('R-012', 'o2_std_max_v'));
        if (_o2Window.every((m) => m.containsKey('o2_b1s2_v')) && s1 > 0) {
          final s2 = _pstdev(_o2Window.map((m) => m['o2_b1s2_v']!));
          window('R-013', cond: s2 / s1 > _p('R-013', 'ratio_min'));
        }
      }
    }

    // R-016: ventana de tiempo en ralentí caliente.
    if (running && stopped && warm) {
      _idleWindow.add((t, rpm));
      final win = _p('R-016', 'window_s').toDouble();
      final covered = _idleWindow.first.$1 <= t - win;
      _idleWindow.removeWhere((e) => e.$1 < t - win);
      if (covered) window('R-016', cond: _pstdev(_idleWindow.map((e) => e.$2)) > _p('R-016', 'rpm_std_min'));
    } else {
      _idleWindow.clear();
    }

    final limit = overrides.speedLimitKmh ?? _p('R-017', 'speed_limit_kmh').toDouble();
    event('R-017', cond: speed != null && speed > limit);
    event(
      'R-018',
      cond: coolant != null && rpm != null && coolant < _p('R-018', 'coolant_max_c') && rpm > _p('R-018', 'rpm_min'),
    );
    return out;
  }

  /// Variante que recibe valores por ID de señal.
  List<RuleTransition> stepById(double t, Map<int, double> byId) => step(t, <String, double>{
    for (final e in byId.entries)
      if (kSignalsById[e.key] != null) kSignalsById[e.key]!.key: e.value,
  });
}

/// R-005: batería baja tras reposo. Devuelve la gravedad (2 media, 3 alta) o null.
int? evaluateRestVoltage({required double offS, required double restV}) {
  final p = kRules['R-005']!;
  if (offS < p.p('rest_min_s') || restV >= p.p('battery_max_v')) return null;
  return restV < p.p('high_below_v') ? 3 : 2;
}

/// R-006: arranque débil a partir de la tensión mínima y la historia de los últimos arranques.
int? evaluateCrank({required double crankV, required List<double> history}) {
  final p = kRules['R-006']!;
  if (crankV < p.p('crank_min_v')) return 2;
  final n = p.p('history').toInt();
  final hist = history.length > n ? history.sublist(history.length - n) : history;
  if (hist.isEmpty) return null;
  final sorted = List<double>.of(hist)..sort();
  final mid = sorted.length ~/ 2;
  final median = sorted.length.isOdd ? sorted[mid] : (sorted[mid - 1] + sorted[mid]) / 2;
  return median - crankV > p.p('drop_v') ? 2 : null;
}
