import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logbox/app/providers.dart';
import 'package:logbox/contract/rules.g.dart';
import 'package:logbox/contract/signals.g.dart';
import 'package:logbox/data/db/database.dart';
import 'package:logbox/ui/format.dart';
import 'package:logbox/ui/screens/home_screen.dart';
import 'package:logbox/ui/screens/live_screen.dart';
import 'package:logbox/ui/theme.dart';
import 'package:logbox/ui/widgets.dart';

class AlertsScreen extends ConsumerWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final all = ref.watch(alertHistoryProvider).value ?? const [];
    return Scaffold(
      appBar: AppBar(title: Text(l.alertsTitle)),
      body: all.isEmpty
          ? EmptyState(l.homeNoAlerts, icon: Icons.notifications_none)
          : ListView.builder(
              itemCount: all.length,
              itemBuilder: (context, i) {
                final a = all[i];
                final open = a.closedAt == null;
                return ListTile(
                  leading: Icon(
                    open ? Icons.warning_amber_rounded : Icons.history,
                    color: open ? LbColors.severity(a.severity) : LbColors.muted,
                  ),
                  title: Text(kRules[a.ruleId]?.titleEs ?? a.ruleId),
                  subtitle: Text('${a.ruleId} · ${dateTime(a.openedAt)}${open ? ' · ${l.alertsOpen}' : ''}'),
                  onTap: () => context.push('/alerts/${a.id}'),
                );
              },
            ),
    );
  }
}

// La familia de proveedores no exporta su tipo público.
// ignore: specify_nonobvious_property_types
final _alertProvider = FutureProvider.family<Alert?, int>((ref, id) {
  final db = ref.watch(dbProvider);
  return (db.select(db.alerts)..where((t) => t.id.equals(id))).getSingleOrNull();
});

/// Ficha de alerta (F-ALERT-04): qué significa, qué hacer y si se puede conducir.
class AlertDetailScreen extends ConsumerWidget {
  const AlertDetailScreen({required this.id, super.key});
  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final a = ref.watch(_alertProvider(id)).value;
    if (a == null) return Scaffold(appBar: AppBar());
    final r = kRules[a.ruleId];
    final snap = decodeValues(a.snapshot);
    final t = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(a.ruleId)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(r?.titleEs ?? a.ruleId, style: t.headlineSmall?.copyWith(color: LbColors.severity(a.severity))),
          const SizedBox(height: 4),
          Text(
            '${dateTime(a.openedAt)} · ${a.source == 'device' ? l.alertSourceDevice : l.alertSourceApp}',
            style: const TextStyle(color: LbColors.muted),
          ),
          const SizedBox(height: 20),
          Text(l.alertMeaning, style: t.titleSmall),
          Text(r?.meaningEs ?? ''),
          const SizedBox(height: 16),
          Text(l.alertAction, style: t.titleSmall),
          Text(r?.actionEs ?? ''),
          const SizedBox(height: 16),
          Text(l.alertCanDrive, style: t.titleSmall),
          Text(r?.canDrive ?? ''),
          if (snap.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(l.dtcFreeze, style: t.titleSmall),
            for (final e in snap.entries)
              if (kSignalsByKey[e.key] case final SignalDef d)
                Text('${d.nameEs}: ${formatSignal(d, e.value)} ${d.unit}'),
          ],
        ],
      ),
    );
  }
}
