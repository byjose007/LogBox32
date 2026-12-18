import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as c;
import 'package:flutter_test/flutter_test.dart';
import 'package:logbox/domain/firmware_package.dart';

Uint8List build(List<int> image, {String? sha}) {
  final header = utf8.encode(
    jsonEncode({
      'version': '1.0.1',
      'size': image.length,
      'sha256': sha ?? c.sha256.convert(image).toString(),
      'signature': base64Encode([0x30, 0x44, 1, 2]),
    }),
  );
  final len = ByteData(4)..setUint32(0, header.length, Endian.little);
  return Uint8List.fromList([...ascii.encode('LBFW'), ...len.buffer.asUint8List(), ...header, ...image]);
}

void main() {
  test('lee un paquete válido', () {
    final p = FirmwarePackage.parse(build(List<int>.generate(1000, (i) => i & 0xff)));
    expect(p.version, '1.0.1');
    expect(p.image.length, 1000);
    expect(p.signature, [0x30, 0x44, 1, 2]);
  });

  test('rechaza un hash que no coincide', () {
    expect(() => FirmwarePackage.parse(build([1, 2, 3], sha: '00' * 32)), throwsFormatException);
  });

  test('rechaza otro tipo de archivo', () {
    expect(() => FirmwarePackage.parse(Uint8List.fromList(utf8.encode('hola mundo'))), throwsFormatException);
  });
}
