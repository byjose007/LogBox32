import 'dart:async';
import 'dart:math' as math;

import 'package:fixnum/fixnum.dart';
import 'package:logbox/ble/device_link.dart';
import 'package:logbox/contract/proto/logbox.pb.dart';
import 'package:logbox/contract/signals.g.dart';

/// Transporte simulado: responde a los comandos como el firmware y deja inyectar tramas y eventos.
/// Se usa en las pruebas y en el modo demostración (sin coche).
class SimTransport implements DeviceTransport {
  SimTransport({this.deviceId = 'lb-000000', this.autoReply = true});

  final String deviceId;
  final bool autoReply;
  final _state = StreamController<LinkState>.broadcast();
  final _frames = StreamController<LiveFrame>.broadcast();
  final _events = StreamController<Event>.broadcast();
  final _responses = StreamController<CommandResponse>.broadcast();
  final _log = StreamController<LogChunk>.broadcast();
  LinkState _current = LinkState.disconnected;
  int seq = 0;

  /// Estado simulado del equipo.
  final List<DtcCode> dtcs = [];
  bool milOn = false;
  final List<LogRecord> stored = [];
  int ackedSeq = 0;
  DateTime? deviceTime;
  DeviceConfig config = DeviceConfig();
  final List<Command> received = [];
  final List<List<int>> otaChunks = [];
  Timer? _demo;

  @override
  Stream<LinkState> get state => _state.stream;
  @override
  LinkState get current => _current;
  @override
  Stream<LiveFrame> get frames => _frames.stream;
  @override
  Stream<Event> get events => _events.stream;
  @override
  Stream<CommandResponse> get responses => _responses.stream;
  @override
  Stream<LogChunk> get logChunks => _log.stream;

  void setState(LinkState s) {
    _current = s;
    _state.add(s);
  }

  int nextSeq() => ++seq;

  Int64 _epoch(DateTime? at) => Int64((at ?? DateTime.now()).millisecondsSinceEpoch);

  /// Emite una trama en vivo con valores reales por ID.
  LiveFrame pushFrame(Map<int, double> values, {DateTime? at}) {
    final f = LiveFrame(
      seq: nextSeq(),
      epochMs: _epoch(at),
      values: [
        for (final e in values.entries) SignalValue(id: e.key, raw: (e.value / kSignalsById[e.key]!.scale).round()),
      ],
    );
    _frames.add(f);
    return f;
  }

  Event pushEvent(
    EventType type, {
    Severity severity = Severity.INFO,
    String ruleId = '',
    String detail = '',
    DateTime? at,
  }) {
    final e = Event(
      seq: nextSeq(),
      epochMs: _epoch(at),
      type: type,
      severity: severity,
      ruleId: ruleId,
      detail: detail,
    );
    _events.add(e);
    return e;
  }

  @override
  Future<DeviceInfo> readInfo() async => DeviceInfo(
    deviceId: deviceId,
    fwVersion: '1.0.0-sim',
    hwRev: 'sim',
    obdProtocol: 3,
    supportedSignals: kSignals.where((s) => s.pid != null).map((s) => s.id),
    elmConnected: true,
    ecuAwake: true,
    schemaVersion: kSchemaVersion,
    elmVersion: 'ELM327 v1.5 (sim)',
  );

  @override
  Future<void> writeCommand(Command c) async {
    received.add(c);
    if (!autoReply) return;
    scheduleMicrotask(() => _reply(c));
  }

  void _ok(Command c, {List<int>? payload, String message = ''}) =>
      _responses.add(CommandResponse(id: c.id, status: Status.OK, payload: payload, message: message));

  void _reply(Command c) {
    switch (c.type) {
      case Command_Type.PING:
        _ok(c, message: '1.0.0-sim');
      case Command_Type.SET_TIME:
        deviceTime = DateTime.fromMillisecondsSinceEpoch(c.argU64.toInt());
        _ok(c);
      case Command_Type.READ_DTC:
        _ok(
          c,
          payload: DtcReport(codes: dtcs, milOn: milOn).writeToBuffer(),
        );
      case Command_Type.CLEAR_DTC:
        dtcs.clear();
        milOn = false;
        _ok(c);
      case Command_Type.READ_FREEZE_FRAME:
        _ok(
          c,
          payload: FreezeFrame(
            dtc: dtcs.isEmpty ? '' : dtcs.first.code,
            values: [
              SignalValue(id: Sig.rpm, raw: 2100),
              SignalValue(id: Sig.coolantC, raw: 88),
            ],
          ).writeToBuffer(),
        );
      case Command_Type.READ_READINESS:
        _ok(c, payload: Readiness(raw: [0x00, 0x07, 0x61, 0x00]).writeToBuffer());
      case Command_Type.FETCH_LOG:
        final from = c.argU64.toInt();
        final recs = stored.where((r) => (r.hasFrame() ? r.frame.seq : r.event.seq) >= from).toList();
        for (final r in recs) {
          _log.add(LogChunk(record: r));
        }
        _log.add(LogChunk(last: true));
        _ok(c, message: '${recs.length} registros');
      case Command_Type.ACK_LOG:
        ackedSeq = c.argU64.toInt();
        stored.removeWhere((r) => (r.hasFrame() ? r.frame.seq : r.event.seq) <= ackedSeq);
        _ok(c);
      case Command_Type.SET_CONFIG:
        config = DeviceConfig.fromBuffer(c.payload);
        _ok(c);
      case Command_Type.OTA_BEGIN:
      case Command_Type.OTA_END:
      case Command_Type.REBOOT:
        _ok(c);
      case Command_Type.WIFI_PANEL:
        _responses.add(CommandResponse(id: c.id, status: Status.NOT_SUPPORTED, message: 'no disponible'));
    }
  }

  @override
  Future<void> writeOta(List<int> chunk) async => otaChunks.add(chunk);

  @override
  Future<void> disconnect() async {
    stopDemo();
    setState(LinkState.disconnected);
  }

  /// Modo demostración: un trayecto urbano sintético (ralentí, arranques y crucero).
  void startDemo() {
    setState(LinkState.connected);
    var t = 0.0;
    var speed = 0.0;
    var coolant = 30.0;
    final rnd = math.Random(7);
    pushEvent(EventType.ENGINE_START, detail: 'crank_v=10.3;rest_v=12.6;off_s=28800');
    pushEvent(EventType.TRIP_START);
    _demo = Timer.periodic(const Duration(milliseconds: 500), (_) {
      t += 0.5;
      final phase = (t ~/ 40) % 3;
      final target = phase == 0 ? 0.0 : (phase == 1 ? 35.0 : 65.0);
      speed += (target - speed).clamp(-3, 3) * 0.5;
      coolant = math.min(90, coolant + 0.15);
      final rpm = speed < 1 ? 750 + rnd.nextDouble() * 30 : 1200 + speed * 30;
      pushFrame({
        Sig.rpm: rpm,
        Sig.speedKmh: speed.roundToDouble(),
        Sig.coolantC: coolant.roundToDouble(),
        Sig.loadPct: speed < 1 ? 22 : 35 + rnd.nextDouble() * 10,
        Sig.throttlePct: speed < 1 ? 14 : 20 + rnd.nextDouble() * 8,
        Sig.mafGps: speed < 1 ? 2.6 : 6 + speed / 10,
        Sig.batteryV: 14.1,
        Sig.iatC: 24,
        Sig.stftB1Pct: (rnd.nextDouble() - 0.5) * 6,
        Sig.ltftB1Pct: 2.3,
        Sig.o2B1s1V: rnd.nextDouble() * 0.8 + 0.1,
        Sig.fuelSysStatus: coolant > 70 ? 2 : 1,
        Sig.fuelLevelPct: 62,
      });
    });
  }

  void stopDemo() {
    _demo?.cancel();
    _demo = null;
  }
}
