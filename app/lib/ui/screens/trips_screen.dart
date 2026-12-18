import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logbox/app/providers.dart';
import 'package:logbox/data/db/database.dart';
import 'package:logbox/domain/scoring.dart';
import 'package:logbox/ui/format.dart';
import 'package:logbox/ui/widgets.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

/// Estilo de mapa abierto sin clave (fase 1; ver ESTADO.md).
const kMapStyle = 'https://tiles.openfreemap.org/styles/liberty';

class TripsScreen extends ConsumerWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final trips = ref.watch(tripsProvider).value ?? const [];
    return Scaffold(
      appBar: AppBar(title: Text(l.tripsTitle), actions: const [LinkBadge()]),
      body: trips.isEmpty
          ? EmptyState(l.homeNoTrips, icon: Icons.route)
          : ListView.builder(
              itemCount: trips.length,
              itemBuilder: (context, i) {
                final t = trips[i];
                final open = t.endAt == null;
                return Card(
                  child: ListTile(
                    leading: open ? const Icon(Icons.directions_car) : ScoreRing(score: t.score ?? 0, size: 44),
                    title: Text(open ? l.tripInProgress : '${n1(t.distanceKm)} km · ${duration(t.durationS)}'),
                    subtitle: Text(dateTime(t.startAt)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push('/trips/${t.id}'),
                  ),
                );
              },
            ),
    );
  }
}

// La familia de proveedores no exporta su tipo público.
// ignore: specify_nonobvious_property_types
final _tripProvider = StreamProvider.family<Trip?, int>((ref, id) {
  final db = ref.watch(dbProvider);
  return (db.select(db.trips)..where((t) => t.id.equals(id))).watchSingleOrNull();
});

class TripDetailScreen extends ConsumerWidget {
  const TripDetailScreen({required this.id, super.key});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = ref.watch(_tripProvider(id)).value;
    final v = ref.watch(vehicleProvider).value;
    if (t == null) return Scaffold(appBar: AppBar());
    final counts = DrivingCounts.fromJson(jsonDecode(t.counts) as Map<String, dynamic>);
    final route = [
      for (final p in jsonDecode(t.route) as List<dynamic>)
        LatLng(((p as List<dynamic>)[0] as num).toDouble(), (p[1] as num).toDouble()),
    ];
    final price = v?.fuelPricePerGal;
    return Scaffold(
      appBar: AppBar(title: Text(dateTime(t.startAt))),
      body: ListView(
        children: [
          SizedBox(
            height: 260,
            child: route.length < 2 ? EmptyState(l.tripNoRoute, icon: Icons.map_outlined) : _RouteMap(route: route),
          ),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  ScoreRing(score: t.score ?? 0, label: l.tripScore),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Wrap(
                      spacing: 20,
                      runSpacing: 12,
                      children: [
                        StatTile(label: l.tripDistance, value: n1(t.distanceKm), unit: 'km'),
                        StatTile(label: l.tripDuration, value: duration(t.durationS)),
                        StatTile(label: l.tripMaxSpeed, value: n0(t.maxSpeed), unit: 'km/h'),
                        StatTile(label: l.tripFuel, value: n1(t.fuelL), unit: 'L'),
                        if (price != null) StatTile(label: l.tripCost, value: money(t.fuelL / litersPerGallon * price)),
                        StatTile(label: l.tripIdle, value: duration(t.idleS)),
                        if (t.maxCoolant != null)
                          StatTile(label: l.tripMaxCoolant, value: n0(t.maxCoolant!), unit: '°C'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Card(
            child: Column(
              children: [
                ListTile(title: Text(l.tripHarshAccel), trailing: Text('${counts.harshAccel}')),
                ListTile(title: Text(l.tripHarshBrake), trailing: Text('${counts.harshBrake}')),
                ListTile(title: Text(l.tripColdRpm), trailing: Text('${counts.coldHighRpm}')),
                ListTile(title: Text(l.tripOverspeed), trailing: Text(n1(counts.overspeedMin))),
                ListTile(title: Text(l.tripIdleOver), trailing: Text(n1(counts.idleMinOver3))),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _RouteMap extends StatelessWidget {
  const _RouteMap({required this.route});
  final List<LatLng> route;

  @override
  Widget build(BuildContext context) {
    final lats = route.map((p) => p.latitude);
    final lons = route.map((p) => p.longitude);
    final bounds = LatLngBounds(
      southwest: LatLng(lats.reduce(math.min), lons.reduce(math.min)),
      northeast: LatLng(lats.reduce(math.max), lons.reduce(math.max)),
    );
    late MapLibreMapController controller;
    return MapLibreMap(
      styleString: kMapStyle,
      initialCameraPosition: CameraPosition(target: route.first, zoom: 13),
      onMapCreated: (c) => controller = c,
      onStyleLoadedCallback: () async {
        await controller.addLine(LineOptions(geometry: route, lineColor: '#2F80ED', lineWidth: 4));
        await controller.moveCamera(CameraUpdate.newLatLngBounds(bounds, left: 40, top: 40, right: 40, bottom: 40));
      },
    );
  }
}
