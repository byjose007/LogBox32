// Las pruebas leen mejor paso a paso que en cascada.
// ignore_for_file: cascade_invocations

import 'dart:convert';

import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logbox/ble/device_link.dart';
import 'package:logbox/ble/sim_transport.dart';
import 'package:logbox/contract/proto/logbox.pb.dart';
import 'package:logbox/contract/signals.g.dart';
import 'package:logbox/data/db/database.dart';
import 'package:logbox/session/session.dart';

class RecordingSink implements AlertSink {
  final List<String> sent = [];
  @override
  Future<void> notify({
    required String ruleId,
    required int severity,
    required String title,
    required String body,
  }) async => sent.add(ruleId);
}

void main() {
  late AppDatabase db;
  late SimTransport sim;
  late DeviceClient client;
  late RecordingSink sink;
  late Session session;
  late int vehicleId;
  var now = DateTime(2026, 12, 18, 8);

  Future<void> settle() async {
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(Duration.zero);
      await session.idle();
    }
  }

  setUp(() async {
    now = DateTime(2026, 12, 18, 8);
    db = AppDatabase(NativeDatabase.memory());
    vehicleId = await db
        .into(db.vehicles)
        .insert(VehiclesCompanion.insert(name: 'RAV4', odometerKm: const Value(150000)));
    sim = SimTransport();
    client = DeviceClient(sim);
    sink = RecordingSink();
    session = Session(db: db, client: client, vehicleId: vehicleId, sink: sink, now: () => now);
    await session.start();
  });

  tearDown(() async {
    await session.dispose();
    await client.dispose();
    await db.close();
  });

  test('al conectar ajusta la hora, lee la información y los DTC', () async {
    sim.dtcs.add(DtcCode(code: 'P0171'));
    sim.milOn = true;
    sim.setState(LinkState.connected);
    await settle();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await settle();
    expect(sim.deviceTime, now);
    expect(session.info?.deviceId, 'lb-000000');
    final dtcs = await db.select(db.dtcReadings).get();
    expect(dtcs.map((d) => d.code), ['P0171']);
    expect(dtcs.single.freeze, isNotNull);
    final v = await db.activeVehicle();
    expect(v?.deviceId, 'lb-000000');
  });

  test('las tramas alimentan el panel, las muestras y las reglas de la app', () async {
    sim.setState(LinkState.connected);
    for (var i = 0; i <= 12; i++) {
      sim.pushFrame({Sig.coolantC: 106, Sig.rpm: 900}, at: now.add(Duration(seconds: i)));
    }
    await settle();
    expect(session.snapshot.values['coolant_c'], 106);
    final open = await db.watchOpenAlerts(vehicleId).first;
    expect(open.map((a) => a.ruleId), ['R-001']); // R-002 necesita 30 s
    expect(sink.sent, contains('R-001'));
    final samples = await db.select(db.samples).get();
    expect(samples.length, 7); // una cada 2 s
  });

  test('una alerta del equipo y de la app sobre la misma regla no se duplica', () async {
    sim.setState(LinkState.connected);
    sim.pushEvent(EventType.ALERT_RAISED, severity: Severity.CRITICAL, ruleId: 'R-001', at: now);
    for (var i = 0; i <= 12; i++) {
      sim.pushFrame({Sig.coolantC: 106}, at: now.add(Duration(seconds: i)));
    }
    await settle();
    final r001 = (await db.select(db.alerts).get()).where((a) => a.ruleId == 'R-001');
    expect(r001.length, 1);
    expect(r001.single.source, 'device');
    expect(sink.sent.where((s) => s == 'R-001').length, 1);
    sim.pushEvent(EventType.ALERT_CLEARED, ruleId: 'R-001', at: now.add(const Duration(minutes: 1)));
    await settle();
    expect(await db.openAlert(vehicleId, 'R-001'), isNull);
  });

  test('no repite la notificación de la misma regla antes de 15 min', () async {
    sim.setState(LinkState.connected);
    sim.pushEvent(EventType.ALERT_RAISED, severity: Severity.HIGH, ruleId: 'R-003', at: now);
    sim.pushEvent(EventType.ALERT_CLEARED, ruleId: 'R-003', at: now);
    await settle();
    now = now.add(const Duration(minutes: 5));
    sim.pushEvent(EventType.ALERT_RAISED, severity: Severity.HIGH, ruleId: 'R-003', at: now);
    sim.pushEvent(EventType.ALERT_CLEARED, ruleId: 'R-003', at: now);
    await settle();
    now = now.add(const Duration(minutes: 16));
    sim.pushEvent(EventType.ALERT_RAISED, severity: Severity.HIGH, ruleId: 'R-003', at: now);
    await settle();
    expect(sink.sent.where((s) => s == 'R-003').length, 2);
    expect((await db.select(db.alerts).get()).length, 3);
  });

  test('viaje: inicio, eventos bruscos, fin con puntuación y odómetro', () async {
    sim.setState(LinkState.connected);
    sim.pushEvent(EventType.TRIP_START, at: now);
    await settle();
    expect(session.snapshot.tripId, isNotNull);
    for (var i = 0; i < 60; i++) {
      sim.pushFrame({Sig.speedKmh: 50, Sig.rpm: 2000, Sig.mafGps: 10}, at: now.add(Duration(seconds: i)));
    }
    sim
      ..pushEvent(EventType.HARSH_ACCEL, at: now.add(const Duration(seconds: 10)))
      ..pushEvent(EventType.HARSH_BRAKE, at: now.add(const Duration(seconds: 20)))
      ..pushEvent(
        EventType.TRIP_END,
        at: now.add(const Duration(minutes: 10)),
        detail: 'distance_km=10.00;duration_s=600;max_speed=50;max_coolant=88;idle_s=0',
      );
    await settle();
    final trip = (await db.select(db.trips).get()).single;
    expect(trip.endAt, isNotNull);
    expect(trip.distanceKm, 10);
    expect(trip.score, closeTo(100 - 100 / 10 * (4 + 5), 1e-9));
    expect(trip.fuelL, greaterThan(0));
    expect(jsonDecode(trip.counts), containsPair('harsh_accel', 1));
    expect((await db.activeVehicle())!.odometerKm, 150010);
    expect(session.snapshot.tripId, isNull);
  });

  test('arranque débil y batería baja tras reposo', () async {
    sim.setState(LinkState.connected);
    sim.pushEvent(EventType.ENGINE_START, at: now, detail: 'crank_v=9.3;rest_v=12.0;off_s=7200');
    await settle();
    final rules = (await db.select(db.alerts).get()).map((a) => a.ruleId);
    expect(rules, containsAll(['R-005', 'R-006']));
    expect((await db.select(db.engineStarts).get()).single.crankV, 9.3);
  });

  test('sincroniza el registro guardado sin duplicar y confirma lo recibido', () async {
    final t0 = now.subtract(const Duration(hours: 2));
    sim.stored.addAll([
      LogRecord(
        event: Event(seq: 10, epochMs: _ms(t0), type: EventType.TRIP_START),
      ),
      LogRecord(
        frame: LiveFrame(
          seq: 11,
          epochMs: _ms(t0.add(const Duration(seconds: 2))),
          values: [SignalValue(id: Sig.speedKmh, raw: 40)],
        ),
      ),
      LogRecord(
        event: Event(
          seq: 12,
          epochMs: _ms(t0.add(const Duration(minutes: 5))),
          type: EventType.TRIP_END,
          detail: 'distance_km=3.00;duration_s=300;max_speed=40;max_coolant=80;idle_s=0',
        ),
      ),
    ]);
    sim.seq = 12;
    sim.setState(LinkState.connected);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await settle();
    expect(sim.ackedSeq, 12);
    expect(await db.getSetting('last_ack_seq'), '12');
    final trips = await db.select(db.trips).get();
    expect(trips.length, 1);
    expect(trips.single.distanceKm, 3);
    expect(sink.sent, isEmpty);
    // Una segunda sincronización no trae nada nuevo.
    expect(await session.syncLog(), 0);
    expect((await db.select(db.deviceEvents).get()).length, 2);
  });

  test('parseDetail', () {
    expect(parseDetail('crank_v=9.8;rest_v=12.4;x=;y'), {'crank_v': 9.8, 'rest_v': 12.4});
  });
}

Int64 _ms(DateTime t) => Int64(t.millisecondsSinceEpoch);
