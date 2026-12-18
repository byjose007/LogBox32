import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logbox/ble/ble_transport.dart';
import 'package:logbox/ble/device_link.dart';
import 'package:logbox/ble/sim_transport.dart';
import 'package:logbox/contract/proto/logbox.pb.dart';
import 'package:logbox/data/db/database.dart';
import 'package:logbox/data/dtc_kb.dart';
import 'package:logbox/domain/rules/rule_engine.dart';
import 'package:logbox/services/background.dart';
import 'package:logbox/services/location.dart';
import 'package:logbox/session/session.dart';

/// Se sustituye en main() (y en pruebas) por la base real.
final dbProvider = Provider<AppDatabase>((ref) => throw UnimplementedError('dbProvider'));

final alertSinkProvider = Provider<AlertSink>((ref) => throw UnimplementedError('alertSinkProvider'));

/// Textos de la notificación del servicio en segundo plano (localizados en main()).
final bgTextsProvider = Provider<({String title, String text})>((ref) => (title: 'LogBox', text: ''));

final dtcKbProvider = FutureProvider<DtcKnowledgeBase>((ref) async {
  final src = await rootBundle.loadString('assets/dtc_kb.json');
  return DtcKnowledgeBase.fromJson(src);
});

final vehicleProvider = StreamProvider<Vehicle?>((ref) => ref.watch(dbProvider).watchActiveVehicle());

/// Id del vehículo activo; solo cambia cuando cambia el vehículo, no con cada actualización del odómetro.
final vehicleIdProvider = Provider<int?>((ref) => ref.watch(vehicleProvider.select((v) => v.value?.id)));

enum LinkMode { none, ble, demo }

class LinkStatus {
  const LinkStatus({this.mode = LinkMode.none, this.state = LinkState.disconnected, this.session, this.client});
  final LinkMode mode;
  final LinkState state;
  final Session? session;
  final DeviceClient? client;

  bool get connected => state == LinkState.connected && client != null;

  LinkStatus copyWith({LinkState? state}) =>
      LinkStatus(mode: mode, state: state ?? this.state, session: session, client: client);
}

/// Gestiona el enlace con el equipo (BLE o demostración) y la sesión asociada.
class LinkController extends Notifier<LinkStatus> {
  DeviceTransport? _transport;
  Session? _session;
  DeviceClient? _client;
  StreamSubscription<LinkState>? _stateSub;
  bool _autoStarted = false;

  @override
  LinkStatus build() {
    ref.onDispose(() => unawaited(_teardown()));
    if (!_autoStarted) {
      _autoStarted = true;
      scheduleMicrotask(_autoStart);
    }
    return const LinkStatus();
  }

  AppDatabase get _db => ref.read(dbProvider);

  Future<void> _autoStart() async {
    final v = await _db.activeVehicle();
    final id = v?.bleRemoteId;
    if (id == null || !ref.mounted) return;
    if (id == 'demo') {
      await startDemo();
    } else {
      await connectBle(id);
    }
  }

  Future<RuleOverrides> _overrides() async {
    double? d(String? s) => s == null ? null : double.tryParse(s);
    return RuleOverrides(
      coolantWarnC: d(await _db.getSetting('temp_warn_c')),
      coolantCritC: d(await _db.getSetting('temp_crit_c')),
      speedLimitKmh: d(await _db.getSetting('speed_limit_kmh')),
    );
  }

  Future<void> _attach(DeviceTransport t, LinkMode mode) async {
    await _teardown();
    final v = await _db.activeVehicle();
    if (v == null || !ref.mounted) return;
    _transport = t;
    final client = DeviceClient(t);
    final session = Session(
      db: _db,
      client: client,
      vehicleId: v.id,
      sink: ref.read(alertSinkProvider),
      location: mode == LinkMode.ble ? phoneLocation() : null,
      overrides: await _overrides(),
    );
    _session = session;
    _client = client;
    if (!ref.mounted) return;
    state = LinkStatus(mode: mode, state: t.current, session: session, client: client);
    _stateSub = t.state.listen((s) {
      if (!ref.mounted) return;
      state = state.copyWith(state: s);
      if (mode == LinkMode.ble) {
        final txt = ref.read(bgTextsProvider);
        unawaited(BackgroundKeeper.start(title: txt.title, text: txt.text));
      }
    });
    await session.start();
  }

  Future<void> connectBle(String remoteId) async {
    final t = BleTransport(remoteId);
    await _attach(t, LinkMode.ble);
    await t.start();
  }

  Future<void> startDemo() async {
    final t = SimTransport(deviceId: 'lb-demo00');
    await _attach(t, LinkMode.demo);
    t.startDemo();
  }

  Future<void> reloadOverrides() async {
    final s = _session;
    if (s != null) s.overrides = await _overrides();
  }

  Future<void> _teardown() async {
    await _stateSub?.cancel();
    _stateSub = null;
    final s = _session;
    final c = _client;
    final t = _transport;
    _transport = null;
    _session = null;
    _client = null;
    await s?.dispose();
    await c?.dispose();
    await t?.disconnect();
  }

  /// Desconecta y olvida el equipo (Ajustes → Olvidar equipo).
  Future<void> forget() async {
    final t = _transport;
    if (t is BleTransport) await t.removeBond();
    await _teardown();
    state = const LinkStatus();
    await BackgroundKeeper.stop();
    final v = await _db.activeVehicle();
    if (v != null) await _db.update(_db.vehicles).replace(v.copyWith(bleRemoteId: const Value(null)));
  }
}

final linkProvider = NotifierProvider<LinkController, LinkStatus>(LinkController.new);

final liveProvider = StreamProvider<LiveSnapshot>((ref) {
  final session = ref.watch(linkProvider.select((s) => s.session));
  if (session == null) return Stream.value(LiveSnapshot.empty);
  return Stream.multi((c) {
    c.add(session.snapshot);
    final sub = session.live.listen(c.add);
    c.onCancel = sub.cancel;
  });
});

Stream<T> _byVehicle<T>(Ref ref, Stream<T> Function(AppDatabase db, int id) f, T empty) {
  final id = ref.watch(vehicleIdProvider);
  if (id == null) return Stream.value(empty);
  return f(ref.watch(dbProvider), id);
}

final openAlertsProvider = StreamProvider<List<Alert>>(
  (ref) => _byVehicle(ref, (db, id) => db.watchOpenAlerts(id), const []),
);
final alertHistoryProvider = StreamProvider<List<Alert>>(
  (ref) => _byVehicle(ref, (db, id) => db.watchAlertHistory(id), const []),
);
final tripsProvider = StreamProvider<List<Trip>>((ref) => _byVehicle(ref, (db, id) => db.watchTrips(id), const []));
final activeDtcsProvider = StreamProvider<List<DtcReading>>(
  (ref) => _byVehicle(ref, (db, id) => db.watchActiveDtcs(id), const []),
);
final dtcHistoryProvider = StreamProvider<List<DtcReading>>(
  (ref) => _byVehicle(ref, (db, id) => db.watchDtcHistory(id), const []),
);
final tasksProvider = StreamProvider<List<MaintenanceTask>>(
  (ref) => _byVehicle(ref, (db, id) => db.watchTasks(id), const []),
);
final servicesProvider = StreamProvider<List<ServiceRecord>>(
  (ref) => _byVehicle(ref, (db, id) => db.watchServices(id), const []),
);
final fuelLogsProvider = StreamProvider<List<FuelLog>>(
  (ref) => _byVehicle(ref, (db, id) => db.watchFuel(id), const []),
);

/// Claves de señales soportadas por el vehículo (para «sin datos» en Salud).
final supportedKeysProvider = Provider<Set<String>>((ref) {
  final live = ref.watch(liveProvider).value;
  return live?.values.keys.toSet() ?? const {};
});

/// Ayuda: DeviceConfig desde los ajustes guardados.
Future<DeviceConfig> configFromSettings(AppDatabase db) async {
  final c = DeviceConfig();
  final name = await db.getSetting('elm_name');
  final mac = await db.getSetting('elm_mac');
  final pin = await db.getSetting('elm_pin');
  if (name != null && name.isNotEmpty) c.elmName = name;
  if (mac != null) c.elmMac = mac;
  if (pin != null && pin.isNotEmpty) c.elmPin = pin;
  int? i(String? s) => s == null ? null : int.tryParse(s);
  final proto = i(await db.getSetting('obd_proto'));
  if (proto != null) c.obdProto = proto;
  final warn = i(await db.getSetting('temp_warn_c'));
  final crit = i(await db.getSetting('temp_crit_c'));
  final speed = i(await db.getSetting('speed_limit_kmh'));
  final buzzer = await db.getSetting('buzzer');
  if (warn != null) c.tempWarnC = warn;
  if (crit != null) c.tempCritC = crit;
  if (speed != null) c.speedLimitKmh = speed;
  if (buzzer != null) c.buzzer = buzzer == 'true';
  return c;
}
