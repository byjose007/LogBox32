/// Estado de una tarea de mantenimiento (F-MAINT-01, F-MAINT-04).
enum DueState { ok, dueSoon, overdue, unknown }

class DueStatus {
  const DueStatus(this.state, {this.kmLeft, this.daysLeft, this.progress = 0});
  final DueState state;
  final double? kmLeft;
  final int? daysLeft;

  /// 0..1 (puede superar 1 si está vencida) por lo que antes ocurra.
  final double progress;
}

/// Vence por lo primero que ocurra: kilómetros o meses.
DueStatus computeDue({
  required double odometerKm,
  required DateTime now,
  int? intervalKm,
  int? intervalMonths,
  double? lastDoneKm,
  DateTime? lastDoneAt,
  int dueSoonKm = 500,
  int dueSoonDays = 15,
}) {
  double? kmLeft;
  int? daysLeft;
  var progress = 0.0;
  if (intervalKm != null && intervalKm > 0 && lastDoneKm != null) {
    final used = odometerKm - lastDoneKm;
    kmLeft = intervalKm - used;
    progress = used / intervalKm;
  }
  if (intervalMonths != null && intervalMonths > 0 && lastDoneAt != null) {
    final due = DateTime(lastDoneAt.year, lastDoneAt.month + intervalMonths, lastDoneAt.day);
    daysLeft = due.difference(now).inDays;
    final total = due.difference(lastDoneAt).inDays;
    if (total > 0) {
      final p = now.difference(lastDoneAt).inDays / total;
      if (p > progress) progress = p;
    }
  }
  if (kmLeft == null && daysLeft == null) return const DueStatus(DueState.unknown);
  final overdue = (kmLeft != null && kmLeft <= 0) || (daysLeft != null && daysLeft <= 0);
  final soon = (kmLeft != null && kmLeft <= dueSoonKm) || (daysLeft != null && daysLeft <= dueSoonDays);
  return DueStatus(
    overdue
        ? DueState.overdue
        : soon
        ? DueState.dueSoon
        : DueState.ok,
    kmLeft: kmLeft,
    daysLeft: daysLeft,
    progress: progress,
  );
}

/// Tareas por defecto al crear un vehículo (el usuario las ajusta; las plantillas por modelo llegan en la fase 2).
class DefaultTask {
  const DefaultTask(this.key, this.km, this.months);
  final String key;
  final int? km;
  final int? months;
}

const List<DefaultTask> kDefaultTasks = <DefaultTask>[
  DefaultTask('oil', 5000, 6),
  DefaultTask('air_filter', 15000, 12),
  DefaultTask('spark_plugs', 30000, 36),
  DefaultTask('coolant', 40000, 24),
  DefaultTask('brakes', 20000, 12),
  DefaultTask('timing_belt', 90000, 72),
];
