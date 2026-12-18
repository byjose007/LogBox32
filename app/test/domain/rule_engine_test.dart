import 'package:flutter_test/flutter_test.dart';
import 'package:logbox/domain/rules/rule_engine.dart';

import 'vectors.dart';

void main() {
  group('reglas sostenidas y de ventana (contract/tests/rules/sustained.json)', () {
    for (final c in listOf(loadVector('rules/sustained.json')['cases'])) {
      test(c['name'] as String, () {
        final rule = c['rule'] as String;
        final engine = RuleEngine();
        final got = <String>[];
        for (final s in listOf(c['samples'])) {
          final sample = (s['v'] as Map<String, dynamic>).map((k, v) => MapEntry(k, (v as num).toDouble()));
          for (final tr in engine.step((s['t'] as num).toDouble(), sample)) {
            if (tr.ruleId == rule) got.add('${tr.t.round()}:${tr.state.name}');
          }
        }
        final expected = [for (final e in listOf(c['expect'])) '${e['t']}:${e['state']}'];
        expect(got, expected);
      });
    }
  });

  group('reglas eléctricas (contract/tests/rules/electrical.json)', () {
    const sev = {2: 'MEDIUM', 3: 'HIGH'};
    for (final c in listOf(loadVector('rules/electrical.json')['cases'])) {
      test(c['name'] as String, () {
        final input = c['input'] as Map<String, dynamic>;
        final int? r;
        if (c['rule'] == 'R-005') {
          r = evaluateRestVoltage(offS: (input['off_s'] as num).toDouble(), restV: (input['rest_v'] as num).toDouble());
        } else {
          r = evaluateCrank(
            crankV: (input['crank_v'] as num).toDouble(),
            history: [for (final h in input['history'] as List<dynamic>) (h as num).toDouble()],
          );
        }
        expect(r == null ? null : sev[r], c['expect']);
      });
    }
  });

  test('los umbrales del usuario sustituyen a los del contrato', () {
    final engine = RuleEngine(overrides: const RuleOverrides(coolantCritC: 100));
    final opened = <RuleTransition>[];
    for (var t = 0; t <= 20; t++) {
      opened.addAll(engine.step(t.toDouble(), {'coolant_c': 101}).where((e) => e.ruleId == 'R-001'));
    }
    expect(opened.map((e) => e.state), [RuleState.open]);
  });
}
