import 'dart:convert';
import 'dart:io';

/// Lee un vector compartido de contract/tests (fuente única para firmware, app y referencia).
Map<String, dynamic> loadVector(String rel) {
  final file = File('../contract/tests/$rel');
  return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
}

List<Map<String, dynamic>> listOf(Object? v) => (v! as List<dynamic>).cast<Map<String, dynamic>>();
