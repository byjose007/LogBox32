import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logbox/app/providers.dart';
import 'package:logbox/contract/proto/logbox.pb.dart';
import 'package:logbox/contract/signals.g.dart';
import 'package:logbox/data/db/database.dart';
import 'package:logbox/data/dtc_kb.dart';
import 'package:logbox/ui/format.dart';
import 'package:logbox/ui/screens/live_screen.dart';
import 'package:logbox/ui/theme.dart';
import 'package:logbox/ui/widgets.dart';

/// Códigos de avería (F-DTC-01..05).
class DtcScreen extends ConsumerStatefulWidget {
  const DtcScreen({super.key});

  @override
  ConsumerState<DtcScreen> createState() => _DtcScreenState();
}

class _DtcScreenState extends ConsumerState<DtcScreen> {
  bool _busy = false;
  DtcReport? _last;
  Readiness? _readiness;

  Future<void> _read() async {
    final s = ref.read(linkProvider).session;
    if (s == null) return showSnack(context, context.l10n.notConnected);
    setState(() => _busy = true);
    _last = await guarded<DtcReport?>(context, s.readDtcs);
    if (!mounted) return;
    _readiness = await guarded(context, () => ref.read(linkProvider).client!.readReadiness());
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _clear() async {
    final l = context.l10n;
    final s = ref.read(linkProvider).session;
    if (s == null) return showSnack(context, l.notConnected);
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.dtcClear),
        content: Text(l.dtcClearConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: Text(l.dtcClear)),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _busy = true);
    await guarded(context, s.clearDtcs);
    if (!mounted) return;
    setState(() => _busy = false);
    showSnack(context, l.dtcCleared);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final active = ref.watch(activeDtcsProvider).value ?? const [];
    final history = (ref.watch(dtcHistoryProvider).value ?? const []).where((d) => d.clearedAt != null).toList();
    final kb = ref.watch(dtcKbProvider).value;
    final connected = ref.watch(linkProvider.select((s) => s.connected));
    final milOn = _last?.milOn ?? active.any((d) => d.milOn);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.dtcTitle),
        bottom: _busy ? const PreferredSize(preferredSize: Size.fromHeight(2), child: LinearProgressIndicator()) : null,
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: connected && !_busy ? _read : null,
                    icon: const Icon(Icons.search),
                    label: Text(l.dtcRead),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: connected && !_busy && active.isNotEmpty ? _clear : null,
                    icon: const Icon(Icons.delete_outline),
                    label: Text(l.dtcClear),
                  ),
                ),
              ],
            ),
          ),
          if (milOn)
            Card(
              child: ListTile(
                leading: const Icon(Icons.engineering, color: LbColors.warn),
                title: Text(l.dtcMilOn),
              ),
            ),
          if (active.isEmpty) EmptyState(l.dtcNone, icon: Icons.check_circle_outline),
          if (kb != null)
            for (final d in active) _DtcCard(reading: d, info: kb.lookup(d.code)),
          if (_readiness != null) ...[
            SectionTitle(l.readinessTitle),
            Card(
              child: ListTile(
                title: Text(_readiness!.raw.map((b) => b.toRadixString(16).padLeft(2, '0')).join(' ').toUpperCase()),
              ),
            ),
          ],
          if (history.isNotEmpty) ...[
            SectionTitle(l.dtcHistory),
            for (final d in history)
              ListTile(
                dense: true,
                title: Text('${d.code} · ${kb?.lookup(d.code).title ?? ''}'),
                subtitle: Text('${dateOnly(d.at)} → ${dateOnly(d.clearedAt!)}'),
              ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _DtcCard extends StatelessWidget {
  const _DtcCard({required this.reading, required this.info});
  final DtcReading reading;
  final DtcInfo info;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final kind = switch (reading.kind) {
      1 => l.dtcPending,
      2 => l.dtcPermanent,
      _ => l.dtcStored,
    };
    final freeze = reading.freeze == null
        ? const <String, dynamic>{}
        : jsonDecode(reading.freeze!) as Map<String, dynamic>;
    return Card(
      child: ExpansionTile(
        shape: const Border(),
        leading: Icon(Icons.error_outline, color: LbColors.severity(info.severity)),
        title: Text('${reading.code} · $kind'),
        subtitle: Text(info.title),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (info.next.isNotEmpty) ...[
            Text(l.dtcNext, style: Theme.of(context).textTheme.labelLarge),
            Text(info.next),
            const SizedBox(height: 8),
          ],
          if (info.causes.isNotEmpty) ...[
            Text(l.dtcCauses, style: Theme.of(context).textTheme.labelLarge),
            for (final c in info.causes) Text('• $c'),
            const SizedBox(height: 8),
          ],
          if (freeze.isNotEmpty) ...[
            Text(l.dtcFreeze, style: Theme.of(context).textTheme.labelLarge),
            for (final e in freeze.entries)
              if (kSignalsByKey[e.key] case final SignalDef d)
                Text('${d.nameEs}: ${formatSignal(d, (e.value as num).toDouble())} ${d.unit}'),
          ],
          Text(dateTime(reading.at), style: const TextStyle(color: LbColors.muted, fontSize: 12)),
        ],
      ),
    );
  }
}
