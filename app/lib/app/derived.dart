import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logbox/app/providers.dart';
import 'package:logbox/data/db/database.dart';
import 'package:logbox/domain/health.dart';
import 'package:logbox/domain/maintenance.dart';

typedef TaskDue = ({MaintenanceTask task, DueStatus due});

/// Estado de cada tarea de mantenimiento con el odómetro actual.
final maintenanceDueProvider = Provider<List<TaskDue>>((ref) {
  final v = ref.watch(vehicleProvider).value;
  final tasks = ref.watch(tasksProvider).value ?? const [];
  if (v == null) return const [];
  final now = DateTime.now();
  final list = [
    for (final t in tasks)
      (
        task: t,
        due: computeDue(
          odometerKm: v.odometerKm,
          now: now,
          intervalKm: t.intervalKm,
          intervalMonths: t.intervalMonths,
          lastDoneKm: t.lastDoneKm,
          lastDoneAt: t.lastDoneAt,
        ),
      ),
  ]..sort((a, b) => b.due.progress.compareTo(a.due.progress));
  return list;
});

/// Salud por sistemas (F-HEALTH-01/04).
final healthProvider = Provider<HealthReport>((ref) {
  final history = ref.watch(alertHistoryProvider).value ?? const [];
  final dtcs = ref.watch(activeDtcsProvider).value ?? const [];
  final kb = ref.watch(dtcKbProvider).value;
  final due = ref.watch(maintenanceDueProvider);
  final collected = collectHealthAlerts(
    alerts: [
      for (final a in history) (ruleId: a.ruleId, severity: a.severity, openedAt: a.openedAt, open: a.closedAt == null),
    ],
    confirmedDtcSeverities: [
      for (final d in dtcs)
        if (d.kind != 1) kb?.lookup(d.code).severity ?? 2,
    ],
    maintenance: [
      for (final d in due)
        (key: d.task.key, overdue: d.due.state == DueState.overdue, dueSoon: d.due.state == DueState.dueSoon),
    ],
    now: DateTime.now(),
  );
  return evaluateHealth(openAlerts: collected, supportedKeys: ref.watch(supportedKeysProvider));
});
