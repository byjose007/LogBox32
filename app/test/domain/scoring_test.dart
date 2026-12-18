import 'package:flutter_test/flutter_test.dart';
import 'package:logbox/domain/scoring.dart';

import 'vectors.dart';

void main() {
  final driving = loadVector('scoring/driving.json');
  final fuel = loadVector('fuel/consumption.json');
  final tol = (fuel['tolerance'] as num).toDouble();

  group('puntuación de conducción', () {
    for (final c in listOf(driving['score'])) {
      test(c['name'] as String, () {
        final s = drivingScore(
          (c['distance_km'] as num).toDouble(),
          DrivingCounts.fromJson(c['counts'] as Map<String, dynamic>),
        );
        expect(s, closeTo((c['score'] as num).toDouble(), 1e-9));
      });
    }
  });

  test('minutos de ralentí por encima de 3 min', () {
    for (final c in listOf(driving['idle_minutes_over_3'])) {
      final eps = [for (final e in c['episodes_s'] as List<dynamic>) (e as num).toDouble()];
      expect(idleMinutesOver(eps), closeTo((c['minutes'] as num).toDouble(), 1e-9));
    }
  });

  group('eventos bruscos', () {
    for (final c in listOf(driving['harsh_events'])) {
      test(c['name'] as String, () {
        final d = HarshDetector();
        final got = <String>[];
        for (final s in c['samples'] as List<dynamic>) {
          final p = s as List<dynamic>;
          final e = d.add((p[0] as num).toDouble(), (p[1] as num).toDouble());
          if (e != null) {
            got.add(
              '${e.t.round()}:${e.kind == HarshKind.accel ? 'HARSH_ACCEL' : 'HARSH_BRAKE'}:${e.accelKmhps.toStringAsFixed(1)}',
            );
          }
        }
        final expected = [
          for (final e in listOf(c['events'])) '${e['t']}:${e['type']}:${(e['accel_kmhps'] as num).toStringAsFixed(1)}',
        ];
        expect(got, expected);
      });
    }
  });

  test('consumo por MAF', () {
    for (final c in listOf(fuel['rate'])) {
      expect(
        fuelRateLph((c['maf_gps'] as num).toDouble(), k: (c['k'] as num).toDouble()),
        closeTo((c['lph'] as num).toDouble(), tol),
      );
    }
  });

  test('calibración del factor k', () {
    for (final c in listOf(fuel['calibration'])) {
      final k = calibrate(
        kOld: (c['k_old'] as num).toDouble(),
        realL: (c['real_l'] as num).toDouble(),
        estimatedL: (c['estimated_l'] as num).toDouble(),
      );
      expect(k, closeTo((c['k_new'] as num).toDouble(), tol));
    }
  });
}
