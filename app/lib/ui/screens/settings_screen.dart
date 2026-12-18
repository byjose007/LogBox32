import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logbox/app/providers.dart';
import 'package:logbox/data/db/database.dart';
import 'package:logbox/domain/firmware_package.dart';
import 'package:logbox/ui/format.dart';
import 'package:logbox/ui/screens/pair_screen.dart';
import 'package:logbox/ui/theme.dart';
import 'package:logbox/ui/widgets.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

/// Protocolos OBD (número ATSP del ELM327). 0 = búsqueda automática.
const _obdProtocols = <int, String>{
  0: 'Automático',
  3: 'ISO 9141-2 (K-line)',
  4: 'KWP2000 inicio lento (K-line)',
  5: 'KWP2000 inicio rápido (K-line)',
  6: 'CAN 11 bits 500 kbps',
  7: 'CAN 29 bits 500 kbps',
  8: 'CAN 11 bits 250 kbps',
  9: 'CAN 29 bits 250 kbps',
};

const _simScenarios = [
  'Ralentí en frío',
  'Ciudad',
  'Autopista',
  'Sobrecalentamiento',
  'Alternador sin carga',
  'Mezcla pobre P0171',
  'Contacto apagado',
];

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _elmName = TextEditingController();
  final _elmMac = TextEditingController();
  final _elmPin = TextEditingController();
  final _warn = TextEditingController();
  final _crit = TextEditingController();
  final _speed = TextEditingController();
  bool _buzzer = true;
  int _proto = 0;
  int? _sim;
  double? _otaProgress;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    {
      final db = ref.read(dbProvider);
      _elmName.text = await db.getSetting('elm_name') ?? 'OBDII';
      _elmMac.text = await db.getSetting('elm_mac') ?? '';
      _elmPin.text = await db.getSetting('elm_pin') ?? '1234';
      _warn.text = await db.getSetting('temp_warn_c') ?? '100';
      _crit.text = await db.getSetting('temp_crit_c') ?? '105';
      _speed.text = await db.getSetting('speed_limit_kmh') ?? '100';
      _buzzer = (await db.getSetting('buzzer') ?? 'true') == 'true';
      _proto = int.tryParse(await db.getSetting('obd_proto') ?? '') ?? 0;
      if (mounted) setState(() {});
    }
  }

  @override
  void dispose() {
    for (final c in [_elmName, _elmMac, _elmPin, _warn, _crit, _speed]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final l = context.l10n;
    final db = ref.read(dbProvider);
    final mac = _elmMac.text.trim().toUpperCase();
    if (mac.isNotEmpty && !RegExp(r'^([0-9A-F]{2}:){5}[0-9A-F]{2}$').hasMatch(mac)) {
      return showSnack(context, l.errorGeneric('MAC'));
    }
    await db.setSetting('elm_name', _elmName.text.trim());
    await db.setSetting('elm_mac', mac);
    await db.setSetting('elm_pin', _elmPin.text.trim());
    for (final (k, c) in [('temp_warn_c', _warn), ('temp_crit_c', _crit), ('speed_limit_kmh', _speed)]) {
      if (int.tryParse(c.text) != null) await db.setSetting(k, c.text);
    }
    await db.setSetting('buzzer', '$_buzzer');
    await db.setSetting('obd_proto', '$_proto');
    await ref.read(linkProvider.notifier).reloadOverrides();
    final client = ref.read(linkProvider).client;
    if (client == null) return;
    final cfg = await configFromSettings(db);
    if (_sim != null) cfg.simScenario = _sim!;
    if (!mounted) return;
    final ok = await guarded(context, () async {
      await client.setConfig(cfg);
      return true;
    });
    if (ok == true && mounted) showSnack(context, l.settingsSent);
  }

  Future<void> _ota() async {
    final l = context.l10n;
    final client = ref.read(linkProvider).client;
    if (client == null) return showSnack(context, l.notConnected);
    final picked = await FilePicker.pickFiles();
    if (picked.isEmpty || !mounted) return;
    final bytes = await picked.single.readAsBytes();
    if (!mounted) return;
    final FirmwarePackage pkg;
    try {
      pkg = FirmwarePackage.parse(bytes);
    } on FormatException {
      return showSnack(context, l.otaInvalid);
    }
    final go = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text('${l.settingsFirmware} ${pkg.version}'),
        content: Text(l.otaWarning),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: Text(l.continueLabel)),
        ],
      ),
    );
    if (go != true || !mounted) return;
    await WakelockPlus.enable();
    if (!mounted) return;
    setState(() => _otaProgress = 0);
    final ok = await guarded(context, () async {
      await client.ota(
        image: pkg.image,
        sha256: pkg.sha256,
        signature: pkg.signature,
        version: pkg.version,
        onProgress: (p) {
          if (mounted) setState(() => _otaProgress = p);
        },
      );
      return true;
    });
    await WakelockPlus.disable();
    if (!mounted) return;
    setState(() => _otaProgress = null);
    if (ok == true) showSnack(context, l.otaDone);
  }

  Future<void> _export() async {
    final db = ref.read(dbProvider);
    final v = await db.activeVehicle();
    if (v == null) return;
    final dir = await getTemporaryDirectory();
    final trips = await (db.select(db.trips)..where((t) => t.vehicleId.equals(v.id))).get();
    final tf = File('${dir.path}/logbox_viajes.csv')
      ..writeAsStringSync(
        [
          'inicio,fin,km,duracion_s,vel_max,temp_max,ralenti_s,litros,puntuacion',
          for (final t in trips)
            '${t.startAt.toIso8601String()},${t.endAt?.toIso8601String() ?? ''},${t.distanceKm},${t.durationS},${t.maxSpeed},${t.maxCoolant ?? ''},${t.idleS},${t.fuelL.toStringAsFixed(2)},${t.score?.toStringAsFixed(1) ?? ''}',
        ].join('\n'),
      );
    final alerts = await (db.select(db.alerts)..where((t) => t.vehicleId.equals(v.id))).get();
    final af = File('${dir.path}/logbox_alertas.csv')
      ..writeAsStringSync(
        [
          'regla,gravedad,abierta,cerrada,origen,valores',
          for (final a in alerts)
            '${a.ruleId},${a.severity},${a.openedAt.toIso8601String()},${a.closedAt?.toIso8601String() ?? ''},${a.source},"${a.snapshot.replaceAll('"', '""')}"',
        ].join('\n'),
      );
    await SharePlus.instance.share(ShareParams(files: [XFile(tf.path), XFile(af.path)]));
  }

  Future<void> _forget() async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.settingsForget),
        content: Text(l.settingsForgetConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: Text(l.settingsForget)),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(linkProvider.notifier).forget();
    if (mounted) context.go('/pair');
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final link = ref.watch(linkProvider);
    final info = ref.watch(liveProvider).value?.info;
    final vehicle = ref.watch(vehicleProvider).value;
    final isSim = info?.fwVersion.contains('sim') ?? false;
    Widget num(TextEditingController c, String label) => Expanded(
      child: TextField(
        controller: c,
        decoration: InputDecoration(labelText: label, isDense: true),
        keyboardType: TextInputType.number,
      ),
    );
    return Scaffold(
      appBar: AppBar(title: Text(l.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          SectionTitle(l.settingsInfo),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.directions_car_outlined),
                  title: Text(vehicle?.name ?? '—'),
                  subtitle: Text(
                    [
                      vehicle?.make,
                      vehicle?.model,
                      vehicle?.year?.toString(),
                    ].whereType<String>().where((s) => s.isNotEmpty).join(' '),
                  ),
                  trailing: const Icon(Icons.edit_outlined),
                  onTap: vehicle == null
                      ? null
                      : () async {
                          final db = ref.read(dbProvider);
                          final upd = await showModalBottomSheet<VehiclesCompanion>(
                            context: context,
                            isScrollControlled: true,
                            builder: (_) => VehicleForm(initial: vehicle),
                          );
                          if (upd != null) {
                            await (db.update(db.vehicles)..where((t) => t.id.equals(vehicle.id))).write(upd);
                          }
                        },
                ),
                ListTile(title: Text(l.settingsDevice), trailing: Text(info?.deviceId ?? '—')),
                ListTile(
                  title: Text(l.settingsFw),
                  trailing: Text(info == null ? '—' : '${info.fwVersion} (${info.hwRev})'),
                ),
                ListTile(
                  title: Text(l.settingsElm),
                  trailing: Text(info?.elmVersion.isNotEmpty ?? false ? info!.elmVersion : '—'),
                ),
                ListTile(
                  title: Text(l.settingsProtocol),
                  trailing: Text(info == null || info.obdProtocol == 0 ? '—' : 'ATDPN ${info.obdProtocol}'),
                ),
              ],
            ),
          ),
          SectionTitle(l.settingsElm),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: _elmName,
                    decoration: InputDecoration(labelText: l.settingsElmName, isDense: true),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _elmMac,
                    decoration: InputDecoration(
                      labelText: l.settingsElmMac,
                      hintText: '00:1D:A5:68:98:8B',
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _elmPin,
                    decoration: InputDecoration(labelText: l.settingsElmPin, isDense: true),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    initialValue: _proto,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l.settingsObdProtocol,
                      helperText: l.settingsObdProtocolHelp,
                      helperMaxLines: 4,
                      isDense: true,
                    ),
                    items: [
                      for (final e in _obdProtocols.entries) DropdownMenuItem(value: e.key, child: Text(e.value)),
                    ],
                    onChanged: (v) => setState(() => _proto = v ?? 0),
                  ),
                ],
              ),
            ),
          ),
          SectionTitle(l.settingsThresholds),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      num(_warn, l.settingsTempWarn),
                      const SizedBox(width: 8),
                      num(_crit, l.settingsTempCrit),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(children: [num(_speed, l.settingsSpeedLimit)]),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _buzzer,
                    onChanged: (v) => setState(() => _buzzer = v),
                    title: Text(l.settingsBuzzer),
                  ),
                  if (isSim)
                    DropdownButtonFormField<int>(
                      initialValue: _sim,
                      decoration: InputDecoration(labelText: l.settingsSim, isDense: true),
                      items: [
                        for (var i = 0; i < _simScenarios.length; i++)
                          DropdownMenuItem(value: i, child: Text(_simScenarios[i])),
                      ],
                      onChanged: (v) => setState(() => _sim = v),
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: FilledButton.icon(onPressed: _save, icon: const Icon(Icons.send), label: Text(l.settingsSend)),
          ),
          SectionTitle(l.settingsDevice),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.sync),
                  title: Text(l.settingsSync),
                  enabled: link.connected,
                  onTap: () async {
                    final n = await link.session?.syncLog() ?? 0;
                    if (context.mounted) showSnack(context, l.settingsSynced(n));
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.system_update_alt),
                  title: Text(l.settingsFirmware),
                  enabled: link.connected && _otaProgress == null,
                  subtitle: _otaProgress == null
                      ? null
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(l.otaProgress((_otaProgress! * 100).toStringAsFixed(0))),
                            LinearProgressIndicator(value: _otaProgress),
                          ],
                        ),
                  onTap: _ota,
                ),
                ListTile(
                  leading: const Icon(Icons.restart_alt),
                  title: Text(l.settingsReboot),
                  enabled: link.connected,
                  onTap: () => guarded(context, () => link.client!.reboot()),
                ),
                ListTile(leading: const Icon(Icons.ios_share), title: Text(l.settingsExport), onTap: _export),
                ListTile(
                  leading: const Icon(Icons.link_off, color: LbColors.bad),
                  title: Text(l.settingsForget),
                  onTap: _forget,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
