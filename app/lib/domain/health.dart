import 'dart:math' as math;

import 'package:logbox/contract/rules.g.dart';

enum HealthLevel { green, amber, red, noData }

class SystemHealth {
  const SystemHealth(this.def, this.level, this.score, this.openRules);
  final HealthSystemDef def;
  final HealthLevel level;
  final double score;
  final List<String> openRules;
}

class HealthReport {
  const HealthReport(this.systems, this.score);
  final List<SystemHealth> systems;
  final int score;
}

/// Señales mínimas para poder evaluar cada sistema (si ninguna está soportada: «sin datos»).
const Map<String, List<String>> _requiredSignals = <String, List<String>>{
  'engine': <String>['rpm', 'ltft_b1_pct', 'mil_on'],
  'cooling': <String>['coolant_c'],
  'electrical': <String>['battery_v'],
  'emissions': <String>['o2_b1s1_v', 'o2_b1s2_v'],
  'maintenance': <String>[],
};

/// Salud por sistemas (F-HEALTH-01) y puntuación 0–100 (F-HEALTH-04, §12.2).
/// `openAlerts`: regla → gravedad (0 INFO … 4 CRITICAL).
HealthReport evaluateHealth({required Map<String, int> openAlerts, required Set<String> supportedKeys}) {
  final systems = <SystemHealth>[];
  var total = 0.0;
  var anyCritical = false;
  for (final s in kHealthSystems) {
    final open = s.rules.where(openAlerts.containsKey).toList();
    var score = s.weight.toDouble();
    var worst = 0;
    for (final r in open) {
      final sev = openAlerts[r]!;
      worst = math.max(worst, sev);
      score -= s.weight * (kHealthPenalty[sev] ?? 0);
      if (sev >= 4) anyCritical = true;
    }
    score = math.max(0, score);
    total += score;
    final req = _requiredSignals[s.key] ?? const <String>[];
    final hasData = req.isEmpty || req.any(supportedKeys.contains);
    final level = open.isEmpty
        ? (hasData ? HealthLevel.green : HealthLevel.noData)
        : worst >= 3
        ? HealthLevel.red
        : HealthLevel.amber;
    systems.add(SystemHealth(s, level, score, open));
  }
  var score = total.round();
  if (anyCritical) score = math.min(score, kHealthCriticalCap);
  return HealthReport(systems, score);
}

/// Reúne las alertas que pesan en la salud:
/// - alertas abiertas (regla → gravedad);
/// - alertas puntuales recientes (R-005, R-006) de los últimos 7 días;
/// - R-008 si hay códigos de avería confirmados (gravedad: la mayor de la base de códigos);
/// - R-020 (aceite) y R-021 (resto) según el mantenimiento: vencido → MEDIUM/LOW, próximo → LOW/—.
Map<String, int> collectHealthAlerts({
  required Iterable<({String ruleId, int severity, DateTime openedAt, bool open})> alerts,
  required Iterable<int> confirmedDtcSeverities,
  required Iterable<({String key, bool overdue, bool dueSoon})> maintenance,
  required DateTime now,
}) {
  final out = <String, int>{};
  void put(String id, int sev) => out[id] = math.max(out[id] ?? -1, sev);
  for (final a in alerts) {
    final recentPoint = (a.ruleId == 'R-005' || a.ruleId == 'R-006') && now.difference(a.openedAt).inDays < 7;
    if (a.open || recentPoint) put(a.ruleId, a.severity);
  }
  final dtc = confirmedDtcSeverities.fold<int>(-1, math.max);
  if (dtc >= 0) put('R-008', math.min(4, dtc));
  for (final m in maintenance) {
    final oil = m.key == 'oil';
    if (m.overdue) {
      put(oil ? 'R-020' : 'R-021', oil ? 2 : 1);
    } else if (m.dueSoon && oil) {
      put('R-020', 1);
    }
  }
  return out;
}
