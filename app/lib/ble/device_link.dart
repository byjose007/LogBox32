import 'dart:async';

import 'package:fixnum/fixnum.dart';
import 'package:logbox/contract/proto/logbox.pb.dart';
import 'package:logbox/contract/signals.g.dart';

/// Estado de la conexión con el equipo LogBox.
enum LinkState { disconnected, connecting, connected }

/// Error de un comando (estado distinto de OK o sin respuesta).
class CommandException implements Exception {
  CommandException(this.status, this.message);
  final Status? status;
  final String message;

  @override
  String toString() => 'CommandException(${status?.name ?? 'TIMEOUT'}: $message)';
}

/// Transporte con el equipo (contract/ble.yaml). Implementado por BLE y por un simulador para pruebas.
abstract class DeviceTransport {
  Stream<LinkState> get state;
  LinkState get current;
  Stream<LiveFrame> get frames;
  Stream<Event> get events;
  Stream<CommandResponse> get responses;
  Stream<LogChunk> get logChunks;

  Future<DeviceInfo> readInfo();
  Future<void> writeCommand(Command c);
  Future<void> writeOta(List<int> chunk);
  Future<void> disconnect();
}

/// Convierte una trama en valores reales por clave de signals.yaml.
Map<String, double> frameValues(Iterable<SignalValue> values) => <String, double>{
  for (final v in values)
    if (kSignalsById[v.id] case final SignalDef d) d.key: d.real(v.raw),
};

/// Hora de una trama/evento: epoch del equipo si lo tiene, si no la del teléfono.
DateTime stampOf(Int64 epochMs, {DateTime? fallback}) =>
    epochMs > 0 ? DateTime.fromMillisecondsSinceEpoch(epochMs.toInt()) : (fallback ?? DateTime.now());

/// Cliente de alto nivel: asocia respuestas por id y expone los comandos de logbox.proto.
class DeviceClient {
  DeviceClient(this.transport) {
    _sub = transport.responses.listen(_onResponse);
  }

  final DeviceTransport transport;
  late final StreamSubscription<CommandResponse> _sub;
  final Map<int, Completer<CommandResponse>> _pending = <int, Completer<CommandResponse>>{};
  int _nextId = 1;

  void _onResponse(CommandResponse r) {
    final c = _pending.remove(r.id);
    if (c != null && !c.isCompleted) c.complete(r);
  }

  Future<CommandResponse> send(
    Command_Type type, {
    Int64? arg,
    List<int>? payload,
    Duration timeout = const Duration(seconds: 8),
  }) async {
    final id = _nextId++;
    final cmd = Command(id: id, type: type, argU64: arg, payload: payload);
    final completer = Completer<CommandResponse>();
    _pending[id] = completer;
    try {
      await transport.writeCommand(cmd);
      final r = await completer.future.timeout(timeout);
      if (r.status != Status.OK) throw CommandException(r.status, r.message);
      return r;
    } on TimeoutException {
      throw CommandException(null, 'sin respuesta del equipo');
    } finally {
      _pending.remove(id);
    }
  }

  Future<String> ping() async => (await send(Command_Type.PING)).message;

  Future<void> setTime(DateTime now) => send(Command_Type.SET_TIME, arg: Int64(now.millisecondsSinceEpoch));

  Future<DtcReport> readDtc() async =>
      DtcReport.fromBuffer((await send(Command_Type.READ_DTC, timeout: const Duration(seconds: 20))).payload);

  Future<void> clearDtc() => send(Command_Type.CLEAR_DTC, timeout: const Duration(seconds: 20));

  Future<FreezeFrame> readFreezeFrame() async => FreezeFrame.fromBuffer(
    (await send(Command_Type.READ_FREEZE_FRAME, timeout: const Duration(seconds: 20))).payload,
  );

  Future<Readiness> readReadiness() async =>
      Readiness.fromBuffer((await send(Command_Type.READ_READINESS, timeout: const Duration(seconds: 20))).payload);

  Future<void> setConfig(DeviceConfig c) => send(Command_Type.SET_CONFIG, payload: c.writeToBuffer());

  Future<void> reboot() => send(Command_Type.REBOOT);

  /// Descarga el registro desde `fromSeq` (F-SYNC-01). Devuelve los registros recibidos hasta el último trozo.
  Future<List<LogRecord>> fetchLog(int fromSeq, {Duration timeout = const Duration(minutes: 3)}) async {
    final records = <LogRecord>[];
    final done = Completer<void>();
    final sub = transport.logChunks.listen((c) {
      if (c.hasRecord()) records.add(c.record);
      if (c.last && !done.isCompleted) done.complete();
    });
    try {
      await send(Command_Type.FETCH_LOG, arg: Int64(fromSeq), timeout: timeout);
      await done.future.timeout(const Duration(seconds: 5), onTimeout: () {});
    } finally {
      await sub.cancel();
    }
    return records;
  }

  Future<void> ackLog(int seq) => send(Command_Type.ACK_LOG, arg: Int64(seq));

  /// Actualización por BLE (F-DEV-04): cabecera firmada, trozos de 240 B y cierre.
  Future<void> ota({
    required List<int> image,
    required List<int> sha256,
    required List<int> signature,
    required String version,
    void Function(double)? onProgress,
    int chunk = 240,
  }) async {
    final begin = OtaBegin(size: image.length, sha256: sha256, signature: signature, version: version);
    await send(Command_Type.OTA_BEGIN, payload: begin.writeToBuffer(), timeout: const Duration(seconds: 30));
    for (var i = 0; i < image.length; i += chunk) {
      final end = i + chunk > image.length ? image.length : i + chunk;
      await transport.writeOta(image.sublist(i, end));
      onProgress?.call(end / image.length);
    }
    await send(Command_Type.OTA_END, timeout: const Duration(seconds: 60));
  }

  Future<void> dispose() async {
    await _sub.cancel();
    for (final c in _pending.values) {
      if (!c.isCompleted) c.completeError(CommandException(null, 'desconectado'));
    }
    _pending.clear();
  }
}
