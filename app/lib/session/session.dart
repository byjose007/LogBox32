import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:drift/drift.dart';
import 'package:logbox/ble/device_link.dart';
import 'package:logbox/contract/proto/logbox.pb.dart';
import 'package:logbox/contract/rules.g.dart';
import 'package:logbox/data/db/database.dart';
import 'package:logbox/domain/rules/rule_engine.dart';
import 'package:logbox/domain/scoring.dart';

/// Aviso al usuario (notificación local). La implementación real usa flutter_local_notifications.
abstract interface class AlertSink {
  Future<void> notify({required String ruleId, required int severity, required String title, required String body});
}

/// Posición del teléfono (para la ruta de los viajes).
typedef GeoFix = ({double lat, double lon, DateTime at});

/// Instantánea de lo que muestra el panel en vivo.
class LiveSnapshot {
  const LiveSnapshot({
    required this.values,
    required this.at,
    required this.info,
    required this.link,
    this.tripId,
    this.tripFuelL = 0,
  });

  final Map<String, double> values;
  final DateTime? at;
  final DeviceInfo? info;
  final LinkState link;
  final int? tripId;
  final double tripFuelL;

  static const empty = LiveSnapshot(values: {}, at: null, info: null, link: LinkState.disconnected);
}

/// Sesión con un equipo: integra tramas, reglas de la app, eventos, viajes, DTC y sincronización del registro.
/// No depende de Flutter: se prueba con un transporte simulado y una base en memoria.
class Session {
  Session({
    required this.db,
    required this.client,
    required this.vehicleId,
    required this.sink,
    this._location,
    DateTime Function()? now,
    RuleOverrides overrides = const RuleOverrides(),
    this.sampleEvery = const Duration(seconds: 2),
  }) : _now = now ?? DateTime.now,
       _engine = RuleEngine(overrides: overrides);

  final AppDatabase db;
  final DeviceClient client;
  final int vehicleId;
  final AlertSink sink;
  final Duration sampleEvery;
  final DateTime Function() _now;
  final RuleEngine _engine;
  final Stream<GeoFix>? _location;

  final _live = StreamController<LiveSnapshot>.broadcast();
  final List<StreamSubscription<dynamic>> _subs = [];
  final Map<String, double> _values = {};
  DateTime? _lastFrameAt;
  DateTime? _lastSampleAt;
  DateTime? _t0;
  DeviceInfo? _info;
  LiveSnapshot _snapshot = LiveSnapshot.empty;
  double _fuelK = 1;
  double _tripFuelL = 0;
  int? _tripId;
  final List<List<double>> _route = [];
  GeoFix? _lastFix;
  bool _syncing = false;
  Future<void> _queue = Future<void>.value();

  Stream<LiveSnapshot> get live => _live.stream;
  LiveSnapshot get snapshot => _snapshot;
  DeviceInfo? get info => _info;

  RuleOverrides get overrides => _engine.overrides;
  set overrides(RuleOverrides o) => _engine.overrides = o;

  Future<void> start() async {
    final v = await (db.select(db.vehicles)..where((t) => t.id.equals(vehicleId))).getSingle();
    _fuelK = v.fuelK;
    _tripId = (await db.openTrip(vehicleId))?.id;
    if (_tripId != null) {
      final trip = await db.openTrip(vehicleId);
      _route.addAll(_decodeRoute(trip!.route));
    }
    final t = client.transport;
    _subs
      ..add(
        t.state.listen((s) {
          _emit();
          if (s == LinkState.connected) _serial(_onConnected);
        }),
      )
      ..add(t.frames.listen((f) => _serial(() => _onFrame(f))))
      ..add(t.events.listen((e) => _serial(() => _onEvent(e, live: true))));
    if (_location != null) _subs.add(_location.listen(_onFix));
    if (t.current == LinkState.connected) _serial(_onConnected);
  }

  /// Ejecuta en orden: tramas, eventos y sincronización tocan la misma base.
  void _serial(Future<void> Function() job) {
    _queue = _queue.then((_) => job()).catchError((Object _) {});
  }

  Future<void> idle() => _queue;

  // ------------------------------------------------------------------ conexión
  Future<void> _onConnected() async {
    try {
      await client.setTime(_now());
      await refreshInfo();
      await db
          .update(db.vehicles)
          .replace(
            (await (db.select(
              db.vehicles,
            )..where((t) => t.id.equals(vehicleId))).getSingle()).copyWith(deviceId: Value(_info?.deviceId)),
          );
      unawaited(
        Future<void>(() async {
          await syncLog();
          await readDtcs();
        }),
      );
    } on CommandException {
      // El equipo puede estar ocupado; se reintenta en la siguiente conexión.
    }
  }

  Future<DeviceInfo?> refreshInfo() async {
    try {
      _info = await client.transport.readInfo();
      _emit();
    } on Object {
      // sin conexión
    }
    return _info;
  }

  // ------------------------------------------------------------------ tramas
  Future<void> _onFrame(LiveFrame f) async {
    final at = stampOf(f.epochMs, fallback: _now());
    final vals = frameValues(f.values);
    final prevAt = _lastFrameAt;
    _values.addAll(vals);
    _lastFrameAt = at;
    _t0 ??= at;
    final t = at.difference(_t0!).inMilliseconds / 1000.0;

    // Consumo integrado con el factor del vehículo (§12.4).
    final maf = _values['maf_gps'];
    if (_tripId != null && maf != null && prevAt != null) {
      final dt = at.difference(prevAt).inMilliseconds / 1000.0;
      if (dt > 0 && dt < 10) _tripFuelL += fuelRateLph(maf, k: _fuelK) * dt / 3600;
    }

    for (final tr in _engine.step(t, vals)) {
      await _onRule(tr, at);
    }

    if (_lastSampleAt == null || at.difference(_lastSampleAt!) >= sampleEvery) {
      _lastSampleAt = at;
      await db
          .into(db.samples)
          .insert(
            SamplesCompanion.insert(
              vehicleId: vehicleId,
              at: at,
              seq: Value(f.seq),
              tripId: Value(_tripId),
              values: jsonEncode(_values),
              lat: Value(_lastFix?.lat),
              lon: Value(_lastFix?.lon),
            ),
            mode: InsertMode.insertOrIgnore,
          );
    }
    _emit();
  }

  void _onFix(GeoFix fix) {
    _lastFix = fix;
    if (_tripId == null) return;
    final last = _route.isEmpty ? null : _route.last;
    if (last != null && _distanceM(last[0], last[1], fix.lat, fix.lon) < 15) return;
    _route.add([fix.lat, fix.lon, fix.at.millisecondsSinceEpoch / 1000]);
  }

  // ------------------------------------------------------------------ reglas
  Future<void> _onRule(RuleTransition tr, DateTime at) async {
    final def = kRules[tr.ruleId];
    if (def == null) return;
    switch (tr.state) {
      case RuleState.open:
        await openAlert(tr.ruleId, def.severity, at, source: 'app');
      case RuleState.closed:
        await closeAlert(tr.ruleId, at);
      case RuleState.event:
        // Las reglas de evento (R-017, R-018) cuentan en la puntuación del viaje; el equipo ya las registra.
        // Sin equipo que las emita (p. ej. muestras antiguas) la app las guarda como evento propio.
        break;
    }
  }

  /// Abre una alerta si no lo está ya (las reglas pueden llegar del equipo y de la app a la vez).
  Future<void> openAlert(String ruleId, int severity, DateTime at, {required String source, String? body}) async {
    if (await db.openAlert(vehicleId, ruleId) != null) return;
    final sev = severity < 0 ? 2 : severity;
    final id = await db
        .into(db.alerts)
        .insert(
          AlertsCompanion.insert(
            vehicleId: vehicleId,
            ruleId: ruleId,
            severity: sev,
            openedAt: at,
            source: Value(source),
            snapshot: Value(jsonEncode(_values)),
          ),
        );
    await _maybeNotify(id, ruleId, sev, at, body: body);
  }

  Future<void> closeAlert(String ruleId, DateTime at) async {
    final a = await db.openAlert(vehicleId, ruleId);
    if (a == null) return;
    await (db.update(db.alerts)..where((t) => t.id.equals(a.id))).write(AlertsCompanion(closedAt: Value(at)));
  }

  /// Alerta puntual (R-005, R-006, R-008…): queda en el historial, ya cerrada.
  Future<void> pointAlert(String ruleId, int severity, DateTime at, {String? body}) async {
    final sev = severity < 0 ? 2 : severity;
    final id = await db
        .into(db.alerts)
        .insert(
          AlertsCompanion.insert(
            vehicleId: vehicleId,
            ruleId: ruleId,
            severity: sev,
            openedAt: at,
            closedAt: Value(at),
            source: const Value('app'),
            snapshot: Value(jsonEncode(_values)),
          ),
        );
    await _maybeNotify(id, ruleId, sev, at, body: body);
  }

  /// Notifica si es de gravedad media o mayor, reciente, y no se avisó de la misma regla en 15 min (F-ALERT-03).
  Future<void> _maybeNotify(int alertId, String ruleId, int severity, DateTime at, {String? body}) async {
    if (severity < 2) return;
    final now = _now();
    if (now.difference(at) > const Duration(minutes: 30)) return; // registro antiguo descargado
    final last = await db.lastNotified(vehicleId, ruleId);
    if (last != null && now.difference(last).inSeconds < RuleDefaults.dedupeNotifyS) return;
    final def = kRules[ruleId];
    await sink.notify(
      ruleId: ruleId,
      severity: severity,
      title: def?.titleEs ?? ruleId,
      body: body ?? def?.actionEs ?? '',
    );
    await (db.update(db.alerts)..where((t) => t.id.equals(alertId))).write(AlertsCompanion(notifiedAt: Value(now)));
  }

  // ------------------------------------------------------------------ eventos del equipo
  Future<void> _onEvent(Event e, {required bool live}) async {
    final at = stampOf(e.epochMs, fallback: _now());
    final isNew = await db.insertEventIfNew(
      DeviceEventsCompanion.insert(
        vehicleId: vehicleId,
        seq: Value(e.seq),
        at: at,
        type: e.type.value,
        severity: e.severity.value,
        ruleId: Value(e.ruleId),
        detail: Value(e.detail),
        snapshot: Value(jsonEncode(frameValues(e.snapshot))),
      ),
    );
    if (!isNew) return;
    switch (e.type) {
      case EventType.ALERT_RAISED:
        await openAlert(e.ruleId, e.severity.value, at, source: 'device');
      case EventType.ALERT_CLEARED:
        await closeAlert(e.ruleId, at);
      case EventType.MIL_ON:
        await openAlert('R-007', kRules['R-007']!.severity, at, source: 'device');
      case EventType.MIL_OFF:
        await closeAlert('R-007', at);
      case EventType.TRIP_START:
        await _tripStart(at);
      case EventType.TRIP_END:
        await _tripEnd(at, parseDetail(e.detail));
      case EventType.ENGINE_START:
        await _engineStart(at, parseDetail(e.detail));
      case EventType.DTC_NEW:
        if (live) unawaited(Future<void>(readDtcs));
        await pointAlert('R-008', -1, at, body: 'Códigos: ${e.detail}');
      case EventType.DTC_CLEARED:
        if (live) unawaited(Future<void>(readDtcs));
      case EventType.EVENT_UNKNOWN:
      case EventType.HARSH_ACCEL:
      case EventType.HARSH_BRAKE:
      case EventType.OVERSPEED_START:
      case EventType.OVERSPEED_END:
      case EventType.COLD_HIGH_RPM:
      case EventType.IDLE_LONG:
      case EventType.LOW_BATTERY:
      case EventType.POWER_LOSS:
      case EventType.IMPACT:
      case EventType.GEOFENCE_ENTER:
      case EventType.GEOFENCE_EXIT:
      case EventType.DEVICE_BOOT:
      case EventType.FW_UPDATED:
        // Quedan en el historial; los de conducción cuentan al cerrar el viaje.
        break;
    }
  }

  Future<void> _tripStart(DateTime at) async {
    if (_tripId != null) return;
    _tripId = await db.into(db.trips).insert(TripsCompanion.insert(vehicleId: vehicleId, startAt: at));
    _tripFuelL = 0;
    _route.clear();
    if (_lastFix != null) _route.add([_lastFix!.lat, _lastFix!.lon, at.millisecondsSinceEpoch / 1000]);
    _emit();
  }

  Future<void> _tripEnd(DateTime at, Map<String, double> d) async {
    var id = _tripId;
    final duration = d['duration_s'] ?? 0;
    id ??= await db
        .into(db.trips)
        .insert(
          TripsCompanion.insert(
            vehicleId: vehicleId,
            startAt: at.subtract(Duration(seconds: duration.round())),
          ),
        );
    final trip = await (db.select(db.trips)..where((t) => t.id.equals(id!))).getSingle();
    final distance = d['distance_km'] ?? 0;
    final counts = await tripCounts(trip.startAt, at);
    var fuel = _tripId == id ? _tripFuelL : 0.0;
    if (fuel == 0) fuel = await _fuelFromSamples(trip.startAt, at);
    await (db.update(db.trips)..where((t) => t.id.equals(id!))).write(
      TripsCompanion(
        endAt: Value(at),
        distanceKm: Value(distance),
        durationS: Value(duration.round()),
        maxSpeed: Value(d['max_speed'] ?? 0),
        maxCoolant: Value(d['max_coolant']),
        idleS: Value((d['idle_s'] ?? 0).round()),
        fuelL: Value(fuel),
        counts: Value(jsonEncode(counts.toJson())),
        score: Value(drivingScore(distance, counts)),
        route: Value(jsonEncode(_tripId == id ? _route : const <List<double>>[])),
      ),
    );
    await _bumpOdometer(distance);
    if (_tripId == id) {
      _tripId = null;
      _tripFuelL = 0;
      _route.clear();
      _emit();
    }
  }

  Future<void> _bumpOdometer(double km) async {
    if (km <= 0) return;
    final v = await (db.select(db.vehicles)..where((t) => t.id.equals(vehicleId))).getSingle();
    await db.update(db.vehicles).replace(v.copyWith(odometerKm: v.odometerKm + km, odometerAt: Value(_now())));
  }

  /// Conteos de §12.3 a partir de los eventos y muestras guardados en el intervalo del viaje.
  Future<DrivingCounts> tripCounts(DateTime from, DateTime to) async {
    final evs = await (db.select(
      db.deviceEvents,
    )..where((t) => t.vehicleId.equals(vehicleId) & t.at.isBetweenValues(from, to))).get();
    int count(EventType type) => evs.where((e) => e.type == type.value).length;
    var idleOver = 0.0;
    for (final e in evs.where((e) => e.type == EventType.IDLE_LONG.value)) {
      final m = parseDetail(e.detail)['minutes'] ?? 0;
      idleOver += math.max(0, m - DrivingScoreDefs.idleFreeS / 60);
    }
    final limit = _engine.overrides.speedLimitKmh ?? kRules['R-017']!.p('speed_limit_kmh').toDouble();
    final samples = await db.samplesBetween(vehicleId, from, to);
    var overS = 0.0;
    for (var i = 1; i < samples.length; i++) {
      final sp = (jsonDecode(samples[i].values) as Map<String, dynamic>)['speed_kmh'] as num?;
      final dt = samples[i].at.difference(samples[i - 1].at).inMilliseconds / 1000;
      if (sp != null && sp > limit && dt < 30) overS += dt;
    }
    return DrivingCounts(
      harshAccel: count(EventType.HARSH_ACCEL),
      harshBrake: count(EventType.HARSH_BRAKE),
      coldHighRpm: count(EventType.COLD_HIGH_RPM),
      overspeedMin: overS / 60,
      idleMinOver3: idleOver,
    );
  }

  Future<double> _fuelFromSamples(DateTime from, DateTime to) async {
    final samples = await db.samplesBetween(vehicleId, from, to);
    var l = 0.0;
    for (var i = 1; i < samples.length; i++) {
      final maf = (jsonDecode(samples[i].values) as Map<String, dynamic>)['maf_gps'] as num?;
      final dt = samples[i].at.difference(samples[i - 1].at).inMilliseconds / 1000;
      if (maf != null && dt < 30) l += fuelRateLph(maf.toDouble(), k: _fuelK) * dt / 3600;
    }
    return l;
  }

  Future<void> _engineStart(DateTime at, Map<String, double> d) async {
    final history = (await db.recentStarts(vehicleId))
        .map((s) => s.crankV)
        .whereType<double>()
        .toList()
        .reversed
        .toList();
    await db
        .into(db.engineStarts)
        .insert(
          EngineStartsCompanion.insert(
            vehicleId: vehicleId,
            at: at,
            crankV: Value(d['crank_v']),
            restV: Value(d['rest_v']),
            offS: Value(d['off_s']?.round()),
          ),
        );
    final rest = d['rest_v'];
    final off = d['off_s'];
    if (rest != null && off != null) {
      final s = evaluateRestVoltage(offS: off, restV: rest);
      if (s != null) await pointAlert('R-005', s, at, body: 'Batería en reposo: ${rest.toStringAsFixed(1)} V');
    }
    final crank = d['crank_v'];
    if (crank != null && crank > 0) {
      final s = evaluateCrank(crankV: crank, history: history);
      if (s != null) {
        await pointAlert('R-006', s, at, body: 'Tensión mínima al arrancar: ${crank.toStringAsFixed(1)} V');
      }
    }
  }

  // ------------------------------------------------------------------ DTC
  Future<DtcReport?> readDtcs() async {
    try {
      final r = await client.readDtc();
      final at = _now();
      final added = await db.applyDtcReport(vehicleId, at, [
        for (final c in r.codes) (c.code, c.kind.value),
      ], milOn: r.milOn);
      if (added.isNotEmpty) {
        // Guarda la foto de congelación con el primer código nuevo.
        try {
          final ff = await client.readFreezeFrame();
          if (ff.values.isNotEmpty) {
            await (db.update(db.dtcReadings)..where(
                  (t) =>
                      t.vehicleId.equals(vehicleId) &
                      t.code.equals(ff.dtc.isEmpty ? added.first : ff.dtc) &
                      t.clearedAt.isNull(),
                ))
                .write(DtcReadingsCompanion(freeze: Value(jsonEncode(frameValues(ff.values)))));
          }
        } on CommandException {
          // sin foto de congelación
        }
      }
      return r;
    } on CommandException {
      return null;
    }
  }

  Future<void> clearDtcs() async {
    await client.clearDtc();
    await readDtcs();
  }

  // ------------------------------------------------------------------ registro
  /// Descarga el registro pendiente del equipo (F-SYNC-01) y confirma lo recibido.
  Future<int> syncLog() async {
    if (_syncing) return 0;
    _syncing = true;
    try {
      final from = int.tryParse(await db.getSetting('last_ack_seq') ?? '') ?? 0;
      final records = await client.fetchLog(from + 1);
      if (records.isEmpty) return 0;
      final events = records.where((r) => r.hasEvent()).map((r) => r.event).toList()
        ..sort((a, b) => a.seq.compareTo(b.seq));
      final frames = records.where((r) => r.hasFrame()).map((r) => r.frame).toList()
        ..sort((a, b) => a.seq.compareTo(b.seq));
      var maxSeq = from;
      await db.batch((b) {
        for (final f in frames) {
          maxSeq = math.max(maxSeq, f.seq);
          b.insert(
            db.samples,
            SamplesCompanion.insert(
              vehicleId: vehicleId,
              at: stampOf(f.epochMs),
              seq: Value(f.seq),
              values: jsonEncode(frameValues(f.values)),
            ),
            mode: InsertMode.insertOrIgnore,
          );
        }
      });
      final done = Completer<void>();
      _serial(() async {
        try {
          for (final e in events) {
            maxSeq = math.max(maxSeq, e.seq);
            await _onEvent(e, live: false);
          }
        } finally {
          done.complete();
        }
      });
      await done.future;
      await client.ackLog(maxSeq);
      await db.setSetting('last_ack_seq', '$maxSeq');
      return records.length;
    } on CommandException {
      return 0;
    } finally {
      _syncing = false;
    }
  }

  // ------------------------------------------------------------------ utilidades
  void _emit() {
    _snapshot = LiveSnapshot(
      values: Map.unmodifiable(_values),
      at: _lastFrameAt,
      info: _info,
      link: client.transport.current,
      tripId: _tripId,
      tripFuelL: _tripFuelL,
    );
    if (!_live.isClosed) _live.add(_snapshot);
  }

  Future<void> dispose() async {
    for (final s in _subs) {
      await s.cancel();
    }
    await _queue;
    if (_tripId != null) {
      await (db.update(
        db.trips,
      )..where((t) => t.id.equals(_tripId!))).write(TripsCompanion(route: Value(jsonEncode(_route))));
    }
    await _live.close();
  }
}

/// "a=1.5;b=2" → {a: 1.5, b: 2}
Map<String, double> parseDetail(String s) => <String, double>{
  for (final part in s.split(';'))
    if (part.split('=') case [final k, final v] when double.tryParse(v) != null) k.trim(): double.parse(v),
};

List<List<double>> _decodeRoute(String json) => [
  for (final p in jsonDecode(json) as List<dynamic>) [for (final x in p as List<dynamic>) (x as num).toDouble()],
];

double _distanceM(double lat1, double lon1, double lat2, double lon2) {
  const r = 6371000.0;
  final p1 = lat1 * math.pi / 180;
  final p2 = lat2 * math.pi / 180;
  final dp = p2 - p1;
  final dl = (lon2 - lon1) * math.pi / 180;
  final a = math.sin(dp / 2) * math.sin(dp / 2) + math.cos(p1) * math.cos(p2) * math.sin(dl / 2) * math.sin(dl / 2);
  return 2 * r * math.asin(math.sqrt(a));
}
