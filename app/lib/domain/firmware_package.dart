import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;

/// Paquete de firmware .lbfw generado por tools/fw-sign:
/// "LBFW" · u32 LE longitud de cabecera · cabecera JSON {version, size, sha256 (hex), signature (base64, DER)} · imagen.
class FirmwarePackage {
  const FirmwarePackage({required this.version, required this.image, required this.sha256, required this.signature});

  factory FirmwarePackage.parse(Uint8List bytes) {
    if (bytes.length < 8 || ascii.decode(bytes.sublist(0, 4), allowInvalid: true) != 'LBFW') {
      throw const FormatException('no es un paquete LBFW');
    }
    final hlen = ByteData.sublistView(bytes, 4, 8).getUint32(0, Endian.little);
    if (8 + hlen > bytes.length) throw const FormatException('cabecera truncada');
    final h = jsonDecode(utf8.decode(bytes.sublist(8, 8 + hlen))) as Map<String, dynamic>;
    final image = Uint8List.sublistView(bytes, 8 + hlen);
    final size = (h['size'] as num).toInt();
    if (image.length != size) throw const FormatException('tamaño incorrecto');
    final shaHex = h['sha256'] as String;
    final digest = sha256Of(image);
    if (_hex(digest) != shaHex.toLowerCase()) throw const FormatException('SHA-256 no coincide');
    return FirmwarePackage(
      version: h['version'] as String,
      image: image,
      sha256: digest,
      signature: base64Decode(h['signature'] as String),
    );
  }

  final String version;
  final Uint8List image;
  final List<int> sha256;
  final List<int> signature;

  static List<int> sha256Of(List<int> data) => crypto.sha256.convert(data).bytes;
}

String _hex(List<int> b) => b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
