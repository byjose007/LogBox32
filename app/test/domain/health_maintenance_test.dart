import 'package:flutter_test/flutter_test.dart';
import 'package:logbox/contract/rules.g.dart';
import 'package:logbox/domain/health.dart';
import 'package:logbox/domain/maintenance.dart';

void main() {
  const all = {'rpm', 'ltft_b1_pct', 'coolant_c', 'battery_v', 'o2_b1s1_v'};

  test('sin alertas la salud es 100 y todo en verde', () {
    final r = evaluateHealth(openAlerts: {}, supportedKeys: all);
    expect(r.score, 100);
    expect(r.systems.every((s) => s.level == HealthLevel.green), isTrue);
  });

  test('una alerta crítica limita la puntuación', () {
    final r = evaluateHealth(openAlerts: {'R-001': 4}, supportedKeys: all);
    expect(r.score, lessThanOrEqualTo(kHealthCriticalCap));
    final cooling = r.systems.firstWhere((s) => s.def.key == 'cooling');
    expect(cooling.level, HealthLevel.red);
    expect(cooling.openRules, ['R-001']);
  });

  test('una alerta media resta según el peso del sistema', () {
    final r = evaluateHealth(openAlerts: {'R-009': 2}, supportedKeys: all);
    final engine = r.systems.firstWhere((s) => s.def.key == 'engine');
    expect(engine.level, HealthLevel.amber);
    expect(r.score, (100 - engine.def.weight * kHealthPenalty[2]!).round());
  });

  test('sistema sin señales soportadas queda sin datos', () {
    final r = evaluateHealth(openAlerts: {}, supportedKeys: {'rpm'});
    expect(r.systems.firstWhere((s) => s.def.key == 'emissions').level, HealthLevel.noData);
  });

  group('mantenimiento', () {
    final now = DateTime(2026, 12, 18);
    test('vence por kilómetros', () {
      final d = computeDue(
        odometerKm: 105200,
        now: now,
        intervalKm: 5000,
        intervalMonths: 6,
        lastDoneKm: 100000,
        lastDoneAt: DateTime(2026, 10),
      );
      expect(d.state, DueState.overdue);
      expect(d.kmLeft, -200);
    });
    test('vence por meses aunque falten kilómetros', () {
      final d = computeDue(
        odometerKm: 101000,
        now: now,
        intervalKm: 5000,
        intervalMonths: 6,
        lastDoneKm: 100000,
        lastDoneAt: DateTime(2026, 6, 10),
      );
      expect(d.state, DueState.overdue);
    });
    test('próxima a vencer', () {
      final d = computeDue(odometerKm: 104700, now: now, intervalKm: 5000, lastDoneKm: 100000);
      expect(d.state, DueState.dueSoon);
    });
    test('sin historial es desconocida', () {
      expect(computeDue(odometerKm: 1000, now: now, intervalKm: 5000).state, DueState.unknown);
    });
  });

  test('reúne alertas abiertas, puntuales recientes, DTC y mantenimiento', () {
    final now = DateTime(2026, 12, 18);
    final m = collectHealthAlerts(
      alerts: [
        (ruleId: 'R-003', severity: 3, openedAt: now, open: true),
        (ruleId: 'R-002', severity: 3, openedAt: now, open: false),
        (ruleId: 'R-006', severity: 2, openedAt: now.subtract(const Duration(days: 2)), open: false),
        (ruleId: 'R-005', severity: 2, openedAt: now.subtract(const Duration(days: 20)), open: false),
      ],
      confirmedDtcSeverities: [2, 3],
      maintenance: [(key: 'oil', overdue: false, dueSoon: true), (key: 'brakes', overdue: true, dueSoon: true)],
      now: now,
    );
    expect(m, {'R-003': 3, 'R-006': 2, 'R-008': 3, 'R-020': 1, 'R-021': 1});
  });
}
