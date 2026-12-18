import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logbox/app/derived.dart';
import 'package:logbox/app/providers.dart';
import 'package:logbox/contract/rules.g.dart';
import 'package:logbox/domain/maintenance.dart';
import 'package:logbox/ui/format.dart';
import 'package:logbox/ui/screens/maintenance_screen.dart';
import 'package:logbox/ui/theme.dart';
import 'package:logbox/ui/widgets.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final vehicle = ref.watch(vehicleProvider).value;
    final health = ref.watch(healthProvider);
    final alerts = ref.watch(openAlertsProvider).value ?? const [];
    final trips = ref.watch(tripsProvider).value ?? const [];
    final dtcs = ref.watch(activeDtcsProvider).value ?? const [];
    final due = ref
        .watch(maintenanceDueProvider)
        .where((d) => d.due.state == DueState.overdue || d.due.state == DueState.dueSoon);
    final live = ref.watch(liveProvider).value;
    final last = trips.where((t) => t.endAt != null).firstOrNull;
    return Scaffold(
      appBar: AppBar(title: Text(vehicle?.name ?? l.appTitle), actions: const [LinkBadge()]),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Card(
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => context.go('/health'),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    ScoreRing(score: health.score.toDouble()),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.homeHealth, style: Theme.of(context).textTheme.titleMedium),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              for (final s in health.systems)
                                Chip(
                                  avatar: Icon(Icons.circle, size: 10, color: LbColors.health(s.level)),
                                  label: Text(s.def.nameEs, style: const TextStyle(fontSize: 11)),
                                  visualDensity: VisualDensity.compact,
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (live != null && live.values.isNotEmpty)
            Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => context.go('/live'),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      StatTile(label: 'RPM', value: n0(live.values['rpm'] ?? 0)),
                      StatTile(label: 'km/h', value: n0(live.values['speed_kmh'] ?? 0)),
                      StatTile(label: '°C', value: n0(live.values['coolant_c'] ?? 0)),
                      StatTile(label: 'V', value: n1(live.values['battery_v'] ?? 0)),
                    ],
                  ),
                ),
              ),
            ),
          SectionTitle(
            l.homeAlerts,
            trailing: TextButton(onPressed: () => context.push('/alerts'), child: Text(l.alertsHistory)),
          ),
          if (alerts.isEmpty)
            Card(
              child: ListTile(
                leading: const Icon(Icons.check_circle_outline, color: LbColors.ok),
                title: Text(l.homeNoAlerts),
              ),
            )
          else
            for (final a in alerts)
              Card(
                child: ListTile(
                  leading: Icon(Icons.warning_amber_rounded, color: LbColors.severity(a.severity)),
                  title: Text(kRules[a.ruleId]?.titleEs ?? a.ruleId),
                  subtitle: Text(kRules[a.ruleId]?.actionEs ?? ''),
                  onTap: () => context.push('/alerts/${a.id}'),
                ),
              ),
          if (dtcs.isNotEmpty) ...[
            SectionTitle(l.homeDtcs),
            Card(
              child: ListTile(
                leading: const Icon(Icons.error_outline, color: LbColors.warn),
                title: Text(dtcs.map((d) => d.code).toSet().join(', ')),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/dtc'),
              ),
            ),
          ],
          SectionTitle(l.homeLastTrip),
          if (last == null)
            Card(child: ListTile(title: Text(l.homeNoTrips)))
          else
            Card(
              child: ListTile(
                leading: ScoreRing(score: last.score ?? 0, size: 44),
                title: Text('${n1(last.distanceKm)} km · ${duration(last.durationS)}'),
                subtitle: Text(dateTime(last.startAt)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/trips/${last.id}'),
              ),
            ),
          if (due.isNotEmpty) ...[
            SectionTitle(l.homeMaintenance),
            for (final d in due)
              Card(
                child: ListTile(
                  leading: Icon(
                    Icons.build_outlined,
                    color: d.due.state == DueState.overdue ? LbColors.bad : LbColors.warn,
                  ),
                  title: Text(taskName(context, d.task)),
                  subtitle: Text(dueText(context, d.due)),
                  onTap: () => context.push('/maintenance'),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

/// Lista de valores guardada como JSON → mapa.
Map<String, double> decodeValues(String json) =>
    (jsonDecode(json) as Map<String, dynamic>).map((k, v) => MapEntry(k, (v as num).toDouble()));
