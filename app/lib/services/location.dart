import 'dart:io';

import 'package:geolocator/geolocator.dart';
import 'package:logbox/session/session.dart';

/// Posiciones del teléfono para la ruta del viaje. Funciona en segundo plano (modo «location» en iOS,
/// servicio en primer plano en Android).
Stream<GeoFix> phoneLocation() {
  final LocationSettings settings;
  if (Platform.isIOS) {
    settings = AppleSettings(
      accuracy: LocationAccuracy.bestForNavigation,
      activityType: ActivityType.automotiveNavigation,
      distanceFilter: 15,
      showBackgroundLocationIndicator: true,
    );
  } else {
    settings = AndroidSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 15,
      intervalDuration: const Duration(seconds: 2),
    );
  }
  return Geolocator.getPositionStream(locationSettings: settings)
      .map((p) => (lat: p.latitude, lon: p.longitude, at: p.timestamp))
      .handleError((Object _) {});
}

Future<bool> ensureLocationPermission() async {
  if (!await Geolocator.isLocationServiceEnabled()) return false;
  var p = await Geolocator.checkPermission();
  if (p == LocationPermission.denied) p = await Geolocator.requestPermission();
  return p == LocationPermission.always || p == LocationPermission.whileInUse;
}
