import 'dart:async';
import 'dart:io';

import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:logbox/ble/device_link.dart';
import 'package:logbox/contract/proto/logbox.pb.dart';

/// UUID de contract/ble.yaml.
abstract final class LbUuids {
  static final Guid service = Guid('c41a0001-9b6e-4b2e-9f4a-1f3c5a7d0e01');
  static final Guid deviceInfo = Guid('c41a0002-9b6e-4b2e-9f4a-1f3c5a7d0e01');
  static final Guid live = Guid('c41a0003-9b6e-4b2e-9f4a-1f3c5a7d0e01');
  static final Guid events = Guid('c41a0004-9b6e-4b2e-9f4a-1f3c5a7d0e01');
  static final Guid command = Guid('c41a0005-9b6e-4b2e-9f4a-1f3c5a7d0e01');
  static final Guid commandResponse = Guid('c41a0006-9b6e-4b2e-9f4a-1f3c5a7d0e01');
  static final Guid logData = Guid('c41a0007-9b6e-4b2e-9f4a-1f3c5a7d0e01');
  static final Guid ota = Guid('c41a0008-9b6e-4b2e-9f4a-1f3c5a7d0e01');
  static const String namePrefix = 'LogBox-';
  static const int mtu = 247;
}

/// Busca equipos LogBox cercanos.
Stream<List<ScanResult>> scanLogBox({Duration timeout = const Duration(seconds: 12)}) {
  unawaited(FlutterBluePlus.startScan(withServices: [LbUuids.service], timeout: timeout));
  return FlutterBluePlus.onScanResults;
}

/// Transporte BLE con reconexión automática (F-DEV-02): autoConnect mantiene el enlace
/// aunque el coche se aleje o el equipo se reinicie, también con la app en segundo plano.
class BleTransport implements DeviceTransport {
  BleTransport(String remoteId) : device = BluetoothDevice.fromId(remoteId);

  final BluetoothDevice device;
  final _state = StreamController<LinkState>.broadcast();
  final _frames = StreamController<LiveFrame>.broadcast();
  final _events = StreamController<Event>.broadcast();
  final _responses = StreamController<CommandResponse>.broadcast();
  final _log = StreamController<LogChunk>.broadcast();
  final List<StreamSubscription<dynamic>> _subs = [];
  LinkState _current = LinkState.disconnected;
  BluetoothCharacteristic? _info;
  BluetoothCharacteristic? _cmd;
  BluetoothCharacteristic? _ota;
  bool _closed = false;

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

  void _set(LinkState s) {
    _current = s;
    _state.add(s);
  }

  Future<void> start() async {
    _subs.add(
      device.connectionState.listen((s) async {
        if (_closed) return;
        if (s == BluetoothConnectionState.connected) {
          try {
            await _setup();
            _set(LinkState.connected);
          } on Object {
            _set(LinkState.connecting);
            await device.disconnect();
          }
        } else if (s == BluetoothConnectionState.disconnected) {
          _set(LinkState.connecting);
        }
      }),
    );
    _set(LinkState.connecting);
    await device.connect(autoConnect: true, mtu: null);
  }

  Future<void> _setup() async {
    if (Platform.isAndroid) {
      await device.requestMtu(LbUuids.mtu);
      // Vínculo cifrado: dispara el diálogo de la clave de 6 dígitos si aún no hay vínculo.
      if (await device.bondState.first != BluetoothBondState.bonded) await device.createBond();
      await device.requestConnectionPriority(connectionPriorityRequest: ConnectionPriority.balanced);
    }
    final services = await device.discoverServices();
    final svc = services.firstWhere((s) => s.uuid == LbUuids.service);
    BluetoothCharacteristic ch(Guid g) => svc.characteristics.firstWhere((c) => c.uuid == g);
    _info = ch(LbUuids.deviceInfo);
    _cmd = ch(LbUuids.command);
    _ota = ch(LbUuids.ota);
    Future<void> sub<T>(Guid g, T Function(List<int>) parse, StreamController<T> out) async {
      final c = ch(g);
      final s = c.onValueReceived.listen((v) {
        if (v.isEmpty) return;
        try {
          out.add(parse(v));
        } on Object {
          // trama corrupta: se descarta
        }
      });
      device.cancelWhenDisconnected(s);
      await c.setNotifyValue(true);
    }

    await sub(LbUuids.commandResponse, CommandResponse.fromBuffer, _responses);
    await sub(LbUuids.events, Event.fromBuffer, _events);
    await sub(LbUuids.logData, LogChunk.fromBuffer, _log);
    await sub(LbUuids.live, LiveFrame.fromBuffer, _frames);
  }

  @override
  Future<DeviceInfo> readInfo() async {
    final c = _info;
    if (c == null) throw CommandException(null, 'desconectado');
    return DeviceInfo.fromBuffer(await c.read());
  }

  @override
  Future<void> writeCommand(Command c) async {
    final ch = _cmd;
    if (ch == null) throw CommandException(null, 'desconectado');
    await ch.write(c.writeToBuffer());
  }

  @override
  Future<void> writeOta(List<int> chunk) async {
    final ch = _ota;
    if (ch == null) throw CommandException(null, 'desconectado');
    await ch.write(chunk, withoutResponse: true);
  }

  @override
  Future<void> disconnect() async {
    _closed = true;
    for (final s in _subs) {
      await s.cancel();
    }
    await device.disconnect();
    _set(LinkState.disconnected);
  }

  /// Quita el vínculo (Ajustes → Revocar). En iOS solo puede hacerse desde Ajustes del sistema.
  Future<void> removeBond() async {
    if (Platform.isAndroid) await device.removeBond();
  }
}
