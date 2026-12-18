import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logbox/app/derived.dart';
import 'package:logbox/app/providers.dart';
import 'package:logbox/data/db/database.dart';
import 'package:logbox/domain/maintenance.dart';
import 'package:logbox/ui/format.dart';
import 'package:logbox/ui/theme.dart';
import 'package:logbox/ui/widgets.dart';

String taskName(BuildContext context, MaintenanceTask t) {
  final l = context.l10n;
  return t.customName ??
      switch (t.key) {
        'oil' => l.taskOil,
        'air_filter' => l.taskAirFilter,
        'spark_plugs' => l.taskSparkPlugs,
        'coolant' => l.taskCoolant,
        'brakes' => l.taskBrakes,
        'timing_belt' => l.taskTimingBelt,
        _ => t.key,
      };
}

String dueText(BuildContext context, DueStatus d) {
  final l = context.l10n;
  final parts = <String>[
    switch (d.state) {
      DueState.overdue => l.maintOverdue,
      DueState.dueSoon => l.maintDueSoon,
      DueState.ok => l.maintOk,
      DueState.unknown => l.maintUnknown,
    },
    if (d.kmLeft != null) l.maintKmLeft(n0(d.kmLeft!)),
    if (d.daysLeft != null) l.maintDaysLeft('${d.daysLeft}'),
  ];
  return parts.join(' · ');
}

/// Mantenimiento (F-MAINT-01..04).
class MaintenanceScreen extends ConsumerWidget {
  const MaintenanceScreen({super.key});

  Future<void> _markDone(BuildContext context, WidgetRef ref, MaintenanceTask t) async {
    final l = context.l10n;
    final db = ref.read(dbProvider);
    final v = await db.activeVehicle();
    if (v == null || !context.mounted) return;
    final odo = TextEditingController(text: v.odometerKm.round().toString());
    final cost = TextEditingController();
    final notes = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(taskName(context, t)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: odo,
              decoration: InputDecoration(labelText: l.vehicleOdometer),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: cost,
              decoration: InputDecoration(labelText: l.maintCost),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: notes,
              decoration: InputDecoration(labelText: l.maintNotes),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: Text(l.save)),
        ],
      ),
    );
    if (ok != true) return;
    final km = double.tryParse(odo.text.replaceAll(',', '.')) ?? v.odometerKm;
    final now = DateTime.now();
    await db.transaction(() async {
      await db
          .into(db.serviceRecords)
          .insert(
            ServiceRecordsCompanion.insert(
              vehicleId: v.id,
              taskKey: Value(t.key),
              at: now,
              odometerKm: km,
              cost: Value(double.tryParse(cost.text.replaceAll(',', '.')) ?? 0),
              notes: Value(notes.text),
            ),
          );
      await (db.update(db.maintenanceTasks)..where((x) => x.id.equals(t.id))).write(
        MaintenanceTasksCompanion(lastDoneKm: Value(km), lastDoneAt: Value(now)),
      );
      if (km > v.odometerKm) await db.update(db.vehicles).replace(v.copyWith(odometerKm: km, odometerAt: Value(now)));
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final due = ref.watch(maintenanceDueProvider);
    final services = ref.watch(servicesProvider).value ?? const [];
    final v = ref.watch(vehicleProvider).value;
    return Scaffold(
      appBar: AppBar(title: Text(l.maintTitle)),
      body: ListView(
        children: [
          if (v != null)
            Card(
              child: ListTile(
                leading: const Icon(Icons.speed),
                title: Text('${n0(v.odometerKm)} km'),
                subtitle: Text(l.vehicleOdometer),
              ),
            ),
          for (final d in due)
            Card(
              child: ListTile(
                leading: CircularProgressIndicator(
                  value: d.due.progress.clamp(0, 1).toDouble(),
                  color: switch (d.due.state) {
                    DueState.overdue => LbColors.bad,
                    DueState.dueSoon => LbColors.warn,
                    _ => LbColors.ok,
                  },
                ),
                title: Text(taskName(context, d.task)),
                subtitle: Text(dueText(context, d.due)),
                trailing: IconButton(
                  icon: const Icon(Icons.check),
                  tooltip: l.maintDone,
                  onPressed: () => _markDone(context, ref, d.task),
                ),
              ),
            ),
          if (services.isNotEmpty) ...[
            SectionTitle(l.dtcHistory),
            for (final s in services)
              ListTile(
                dense: true,
                title: Text('${s.taskKey ?? ''} · ${n0(s.odometerKm)} km'),
                subtitle: Text('${dateOnly(s.at)}${s.notes.isNotEmpty ? ' · ${s.notes}' : ''}'),
                trailing: Text(money(s.cost)),
              ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
