import 'dart:math' as math;

import 'package:logbox/contract/rules.g.dart';

/// Conteos de un viaje para la puntuación de conducción (§12.3).
class DrivingCounts {
  const DrivingCounts({
    this.harshAccel = 0,
    this.harshBrake = 0,
    this.coldHighRpm = 0,
    this.overspeedMin = 0,
    this.idleMinOver3 = 0,
  });

  factory DrivingCounts.fromJson(Map<String, dynamic> j) => DrivingCounts(
    harshAccel: (j['harsh_accel'] as num? ?? 0).toInt(),
    harshBrake: (j['harsh_brake'] as num? ?? 0).toInt(),
    coldHighRpm: (j['cold_high_rpm'] as num? ?? 0).toInt(),
    overspeedMin: (j['overspeed_min'] as num? ?? 0).toDouble(),
    idleMinOver3: (j['idle_min_over_3'] as num? ?? 0).toDouble(),
  );

  final int harshAccel;
  final int harshBrake;
  final int coldHighRpm;
  final double overspeedMin;
  final double idleMinOver3;

  DrivingCounts operator +(DrivingCounts o) => DrivingCounts(
    harshAccel: harshAccel + o.harshAccel,
    harshBrake: harshBrake + o.harshBrake,
    coldHighRpm: coldHighRpm + o.coldHighRpm,
    overspeedMin: overspeedMin + o.overspeedMin,
    idleMinOver3: idleMinOver3 + o.idleMinOver3,
  );

  Map<String, num> toJson() => <String, num>{
    'harsh_accel': harshAccel,
    'harsh_brake': harshBrake,
    'cold_high_rpm': coldHighRpm,
    'overspeed_min': overspeedMin,
    'idle_min_over_3': idleMinOver3,
  };
}

/// P = max(0, 100 − 100/d · (4A + 5F + 3C + E + 0,5R)), con d ≥ 5 km.
double drivingScore(double distanceKm, DrivingCounts c) {
  final d = math.max(distanceKm, DrivingScoreDefs.minDistanceKm);
  final penalty =
      DrivingScoreDefs.wHarshAccel * c.harshAccel +
      DrivingScoreDefs.wHarshBrake * c.harshBrake +
      DrivingScoreDefs.wColdHighRpm * c.coldHighRpm +
      DrivingScoreDefs.wOverspeedMin * c.overspeedMin +
      DrivingScoreDefs.wIdleMinOver3 * c.idleMinOver3;
  return math.max(0, 100 - 100 / d * penalty);
}

/// Minutos de ralentí por encima de 3 min seguidos.
double idleMinutesOver(List<double> episodesS) =>
    episodesS.fold<double>(0, (a, e) => a + math.max(0, e - DrivingScoreDefs.idleFreeS)) / 60;

/// Consumo instantáneo por MAF (§12.4), en L/h.
double fuelRateLph(double mafGps, {double k = 1}) => mafGps * 3600 / (FuelDefs.afr * FuelDefs.densityGPerL) * k;

/// Nuevo factor de calibración entre dos tanques llenos.
double calibrate({required double kOld, required double realL, required double estimatedL}) {
  if (estimatedL <= 0) return kOld;
  const a = FuelDefs.calibrationAlpha;
  return (1 - a) * kOld + a * (realL / estimatedL);
}

const double litersPerGallon = 3.785411784;

enum HarshKind { accel, brake }

class HarshEvent {
  const HarshEvent(this.t, this.kind, this.accelKmhps);
  final double t;
  final HarshKind kind;
  final double accelKmhps;
}

/// Detector de aceleraciones y frenadas bruscas a partir de la velocidad (§12.3).
/// Mismo criterio que el firmware; se usa cuando la velocidad llega del GPS del teléfono.
class HarshDetector {
  double? _t;
  double? _v;
  final Map<HarshKind, double> _last = <HarshKind, double>{};

  HarshEvent? add(double t, double speedKmh) {
    final t0 = _t;
    final v0 = _v;
    _t = t;
    _v = speedKmh;
    if (t0 == null || v0 == null || t <= t0) return null;
    final a = (speedKmh - v0) / (t - t0);
    final HarshKind kind;
    if (a > DrivingScoreDefs.harshAccelKmhps) {
      kind = HarshKind.accel;
    } else if (a < DrivingScoreDefs.harshBrakeKmhps) {
      kind = HarshKind.brake;
    } else {
      return null;
    }
    final last = _last[kind];
    if (last != null && t - last < DrivingScoreDefs.eventGapS) return null;
    _last[kind] = t;
    return HarshEvent(t, kind, a);
  }
}
