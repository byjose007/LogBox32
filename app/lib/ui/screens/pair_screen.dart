import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logbox/app/providers.dart';
import 'package:logbox/ble/ble_transport.dart';
import 'package:logbox/data/db/database.dart';
import 'package:logbox/domain/maintenance.dart';
import 'package:logbox/ui/format.dart';
import 'package:logbox/ui/widgets.dart';

/// Busca equipos LogBox, conecta (vínculo con clave de 6 dígitos) y crea el perfil del vehículo (F-DEV-01, F-DEV-05).
class PairScreen extends ConsumerStatefulWidget {
  const PairScreen({super.key});

  @override
  ConsumerState<PairScreen> createState() => _PairScreenState();
}

class _PairScreenState extends ConsumerState<PairScreen> {
  StreamSubscription<List<ScanResult>>? _sub;
  List<ScanResult> _results = [];
  bool _scanning = false;

  @override
  void initState() {
    super.initState();
    unawaited(_scan());
  }

  Future<void> _scan() async {
    await _sub?.cancel();
    setState(() {
      _results = [];
      _scanning = true;
    });
    try {
      await FlutterBluePlus.adapterState
          .where((s) => s == BluetoothAdapterState.on)
          .first
          .timeout(const Duration(seconds: 5));
      _sub = scanLogBox().listen((r) => setState(() => _results = r));
      await FlutterBluePlus.isScanning.where((s) => !s).first;
    } on Object {
      // Bluetooth apagado o sin permiso
    }
    if (mounted) setState(() => _scanning = false);
  }

  @override
  void dispose() {
    unawaited(_sub?.cancel());
    unawaited(FlutterBluePlus.stopScan());
    super.dispose();
  }

  Future<void> _choose(String remoteId) async {
    await FlutterBluePlus.stopScan();
    if (!mounted) return;
    final ok = await _ensureVehicle(remoteId);
    if (!ok || !mounted) return;
    if (remoteId == 'demo') {
      await ref.read(linkProvider.notifier).startDemo();
    } else {
      await ref.read(linkProvider.notifier).connectBle(remoteId);
    }
    if (mounted) context.go('/home');
  }

  /// Crea el vehículo la primera vez; si ya existe, solo actualiza el equipo vinculado.
  Future<bool> _ensureVehicle(String remoteId) async {
    final db = ref.read(dbProvider);
    final v = await db.activeVehicle();
    if (v != null) {
      await db.update(db.vehicles).replace(v.copyWith(bleRemoteId: Value(remoteId)));
      return true;
    }
    if (!mounted) return false;
    final created = await showModalBottomSheet<VehiclesCompanion>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const VehicleForm(),
    );
    if (created == null) return false;
    final id = await db.into(db.vehicles).insert(created.copyWith(bleRemoteId: Value(remoteId)));
    final now = DateTime.now();
    for (final t in kDefaultTasks) {
      await db
          .into(db.maintenanceTasks)
          .insert(
            MaintenanceTasksCompanion.insert(
              vehicleId: id,
              key: t.key,
              intervalKm: Value(t.km),
              intervalMonths: Value(t.months),
              lastDoneKm: Value(created.odometerKm.value),
              lastDoneAt: Value(now),
            ),
          );
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.pairTitle)),
      body: ListView(
        children: [
          Padding(padding: const EdgeInsets.all(16), child: Text(l.pairPasskeyHint)),
          if (_scanning) ListTile(leading: const CircularProgressIndicator(), title: Text(l.pairScanning)),
          if (!_scanning && _results.isEmpty) EmptyState(l.pairNone, icon: Icons.bluetooth_searching),
          for (final r in _results)
            Card(
              child: ListTile(
                leading: const Icon(Icons.memory),
                title: Text(
                  r.advertisementData.advName.isNotEmpty ? r.advertisementData.advName : r.device.remoteId.str,
                ),
                subtitle: Text('${r.device.remoteId.str} · ${r.rssi} dBm'),
                trailing: FilledButton(onPressed: () => _choose(r.device.remoteId.str), child: Text(l.pairConnect)),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                OutlinedButton.icon(
                  onPressed: _scanning ? null : _scan,
                  icon: const Icon(Icons.refresh),
                  label: Text(l.pairScanAgain),
                ),
                const SizedBox(height: 8),
                TextButton(onPressed: () => _choose('demo'), child: Text(l.pairDemo)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Formulario del perfil del vehículo (F-DEV-05).
class VehicleForm extends StatefulWidget {
  const VehicleForm({super.key, this.initial});
  final Vehicle? initial;

  @override
  State<VehicleForm> createState() => _VehicleFormState();
}

class _VehicleFormState extends State<VehicleForm> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.initial?.name ?? '');
  late final _make = TextEditingController(text: widget.initial?.make ?? '');
  late final _model = TextEditingController(text: widget.initial?.model ?? '');
  late final _year = TextEditingController(text: widget.initial?.year?.toString() ?? '');
  late final _odo = TextEditingController(text: widget.initial?.odometerKm.round().toString() ?? '');
  late final _tank = TextEditingController(text: widget.initial?.tankL?.toString() ?? '');
  late final _price = TextEditingController(text: widget.initial?.fuelPricePerGal?.toString() ?? '');

  @override
  void dispose() {
    for (final c in [_name, _make, _model, _year, _odo, _tank, _price]) {
      c.dispose();
    }
    super.dispose();
  }

  double? _d(TextEditingController c) => double.tryParse(c.text.replaceAll(',', '.'));

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Widget field(TextEditingController c, String label, {bool number = false, bool required = false}) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: c,
        decoration: InputDecoration(labelText: label),
        keyboardType: number ? const TextInputType.numberWithOptions(decimal: true) : TextInputType.text,
        validator: required ? (v) => (v == null || v.trim().isEmpty) ? '—' : null : null,
      ),
    );
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, MediaQuery.of(context).viewInsets.bottom + 16),
      child: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l.vehicleTitle, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              field(_name, l.vehicleName, required: true),
              Row(
                children: [
                  Expanded(child: field(_make, l.vehicleMake)),
                  const SizedBox(width: 8),
                  Expanded(child: field(_model, l.vehicleModel)),
                ],
              ),
              Row(
                children: [
                  Expanded(child: field(_year, l.vehicleYear, number: true)),
                  const SizedBox(width: 8),
                  Expanded(child: field(_odo, l.vehicleOdometer, number: true, required: true)),
                ],
              ),
              Row(
                children: [
                  Expanded(child: field(_tank, l.vehicleTank, number: true)),
                  const SizedBox(width: 8),
                  Expanded(child: field(_price, l.vehicleFuelPrice, number: true)),
                ],
              ),
              FilledButton(
                onPressed: () {
                  if (!_form.currentState!.validate()) return;
                  Navigator.pop(
                    context,
                    VehiclesCompanion.insert(
                      name: _name.text.trim(),
                      make: Value(_make.text.trim()),
                      model: Value(_model.text.trim()),
                      year: Value(int.tryParse(_year.text)),
                      odometerKm: Value(_d(_odo) ?? 0),
                      odometerAt: Value(DateTime.now()),
                      tankL: Value(_d(_tank)),
                      fuelPricePerGal: Value(_d(_price)),
                    ),
                  );
                },
                child: Text(l.save),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
