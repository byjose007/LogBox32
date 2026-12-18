import 'package:drift/drift.dart' show BooleanExpressionOperators, OrderingTerm, Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logbox/app/providers.dart';
import 'package:logbox/data/db/database.dart';
import 'package:logbox/domain/scoring.dart';
import 'package:logbox/ui/format.dart';
import 'package:logbox/ui/widgets.dart';

/// Combustible y gastos (F-COST-01..03) con calibración del factor k entre tanques llenos (§12.4).
class CostsScreen extends ConsumerWidget {
  const CostsScreen({super.key});

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    final db = ref.read(dbProvider);
    final v = await db.activeVehicle();
    if (v == null || !context.mounted) return;
    final gal = TextEditingController();
    final total = TextEditingController();
    final odo = TextEditingController(text: v.odometerKm.round().toString());
    var full = true;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (c, setState) => AlertDialog(
          title: Text(l.fuelAdd),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: gal,
                decoration: InputDecoration(labelText: l.fuelGallons),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: total,
                decoration: InputDecoration(labelText: l.fuelTotal),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: odo,
                decoration: InputDecoration(labelText: l.fuelOdometer),
                keyboardType: TextInputType.number,
              ),
              CheckboxListTile(
                value: full,
                onChanged: (x) => setState(() => full = x ?? true),
                title: Text(l.fuelFull),
                contentPadding: EdgeInsets.zero,
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.cancel)),
            FilledButton(onPressed: () => Navigator.pop(c, true), child: Text(l.save)),
          ],
        ),
      ),
    );
    if (ok != true) return;
    double? d(TextEditingController c) => double.tryParse(c.text.replaceAll(',', '.'));
    final gallons = d(gal);
    if (gallons == null || gallons <= 0) return;
    final liters = gallons * litersPerGallon;
    final km = d(odo) ?? v.odometerKm;
    final now = DateTime.now();
    final prevFull =
        await (db.select(db.fuelLogs)
              ..where((t) => t.vehicleId.equals(v.id) & t.fullTank.equals(true))
              ..orderBy([(t) => OrderingTerm.desc(t.at)])
              ..limit(1))
            .getSingleOrNull();
    double? estimated;
    var newK = v.fuelK;
    if (full && prevFull != null) {
      // Litros estimados sin factor (k = 1) desde el lleno anterior.
      estimated = await db.estimatedFuelSince(v.id, prevFull.at) / v.fuelK;
      if (estimated > 1) newK = calibrate(kOld: v.fuelK, realL: liters, estimatedL: estimated);
    }
    await db
        .into(db.fuelLogs)
        .insert(
          FuelLogsCompanion.insert(
            vehicleId: v.id,
            at: now,
            odometerKm: km,
            liters: liters,
            totalCost: d(total) ?? 0,
            fullTank: Value(full),
            estimatedL: Value(estimated),
          ),
        );
    final pricePerGal = d(total) != null ? d(total)! / gallons : v.fuelPricePerGal;
    await db
        .update(db.vehicles)
        .replace(
          v.copyWith(
            fuelK: newK,
            fuelPricePerGal: Value(pricePerGal),
            odometerKm: km > v.odometerKm ? km : v.odometerKm,
          ),
        );
    if (newK != v.fuelK && context.mounted) showSnack(context, l.fuelCalibrated);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final v = ref.watch(vehicleProvider).value;
    final logs = ref.watch(fuelLogsProvider).value ?? const <FuelLog>[];
    final services = ref.watch(servicesProvider).value ?? const [];
    final now = DateTime.now();
    bool thisMonth(DateTime d) => d.year == now.year && d.month == now.month;
    final month =
        logs.where((f) => thisMonth(f.at)).fold<double>(0, (a, f) => a + f.totalCost) +
        services.where((s) => thisMonth(s.at)).fold<double>(0, (a, s) => a + s.cost);
    return Scaffold(
      appBar: AppBar(title: Text(l.costsTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _add(context, ref),
        icon: const Icon(Icons.local_gas_station),
        label: Text(l.fuelAdd),
      ),
      body: ListView(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  StatTile(label: l.fuelMonth, value: money(month)),
                  if (v != null) StatTile(label: 'k', value: v.fuelK.toStringAsFixed(3)),
                ],
              ),
            ),
          ),
          for (var i = 0; i < logs.length; i++)
            ListTile(
              leading: const Icon(Icons.local_gas_station_outlined),
              title: Text('${n1(logs[i].liters / litersPerGallon)} gal · ${money(logs[i].totalCost)}'),
              subtitle: Text(
                [
                  dateOnly(logs[i].at),
                  '${n0(logs[i].odometerKm)} km',
                  if (i + 1 < logs.length && logs[i].fullTank)
                    '${n1((logs[i].odometerKm - logs[i + 1].odometerKm) / (logs[i].liters / litersPerGallon))} ${l.fuelKmPerGal}',
                ].join(' · '),
              ),
            ),
          const SizedBox(height: 96),
        ],
      ),
    );
  }
}
