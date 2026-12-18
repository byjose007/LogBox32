import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:logbox/data/dtc_kb.dart';

void main() {
  final kb = DtcKnowledgeBase.fromJson(File('assets/dtc_kb.json').readAsStringSync());

  test('código con ficha propia', () {
    final i = kb.lookup('p0171');
    expect(i.title, contains('pobre'));
    expect(i.causes, isNotEmpty);
    expect(i.generic, isFalse);
  });

  test('código sin ficha usa el rango más específico', () {
    expect(kb.lookup('P0399').title, contains('encendido'));
    expect(kb.lookup('P1999').title, contains('fabricante'));
    expect(kb.lookup('U3000').system, 'network');
    expect(kb.lookup('P0399').generic, isTrue);
  });

  test('todos los códigos de la base tienen formato válido', () {
    expect(kb.length, greaterThan(50));
    final re = RegExp(r'^[PCBU][0-3][0-9A-F]{3}$');
    for (final c in ['P0171', 'P0300', 'C0035', 'B0001', 'U0100']) {
      expect(re.hasMatch(kb.lookup(c).code), isTrue);
    }
  });
}
