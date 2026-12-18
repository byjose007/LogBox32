import 'dart:convert';

/// Explicación de un código de avería (F-DTC-02). Textos propios en assets/dtc_kb.json.
class DtcInfo {
  const DtcInfo({
    required this.code,
    required this.title,
    required this.system,
    required this.severity,
    this.next = '',
    this.causes = const [],
    this.generic = false,
  });

  final String code;
  final String title;
  final String system;

  /// 1 baja … 4 crítica.
  final int severity;
  final String next;
  final List<String> causes;

  /// true si no hay ficha propia y se describe por el rango del código.
  final bool generic;
}

class DtcKnowledgeBase {
  DtcKnowledgeBase._(this._codes, this._ranges);

  factory DtcKnowledgeBase.fromJson(String source) {
    final j = jsonDecode(source) as Map<String, dynamic>;
    final codes = <String, DtcInfo>{};
    for (final e in (j['codes'] as Map<String, dynamic>).entries) {
      final m = e.value as Map<String, dynamic>;
      codes[e.key] = DtcInfo(
        code: e.key,
        title: m['t'] as String,
        system: m['s'] as String,
        severity: (m['sev'] as num).toInt(),
        next: m['next'] as String? ?? '',
        causes: [for (final c in m['causes'] as List<dynamic>? ?? const []) c as String],
      );
    }
    final ranges = [
      for (final r in j['ranges'] as List<dynamic>)
        (prefix: (r as Map<String, dynamic>)['p'] as String, system: r['s'] as String, title: r['t'] as String),
    ]..sort((a, b) => b.prefix.length.compareTo(a.prefix.length));
    return DtcKnowledgeBase._(codes, ranges);
  }

  final Map<String, DtcInfo> _codes;
  final List<({String prefix, String system, String title})> _ranges;

  int get length => _codes.length;

  DtcInfo lookup(String raw) {
    final code = raw.trim().toUpperCase();
    final known = _codes[code];
    if (known != null) return known;
    for (final r in _ranges) {
      if (code.startsWith(r.prefix)) {
        return DtcInfo(
          code: code,
          title: r.title,
          system: r.system,
          severity: 2,
          next: 'Haz revisar el vehículo en un taller de confianza y menciona este código.',
          generic: true,
        );
      }
    }
    return DtcInfo(code: code, title: 'Código desconocido', system: 'engine', severity: 2, generic: true);
  }
}
