import 'dart:collection';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logbox/app/providers.dart';
import 'package:logbox/contract/signals.g.dart';
import 'package:logbox/session/session.dart';
import 'package:logbox/ui/format.dart';
import 'package:logbox/ui/theme.dart';
import 'package:logbox/ui/widgets.dart';

/// Panel en vivo (F-LIVE-01/02): todas las señales recibidas y la gráfica de la elegida.
class LiveScreen extends ConsumerStatefulWidget {
  const LiveScreen({super.key});

  @override
  ConsumerState<LiveScreen> createState() => _LiveScreenState();
}

class _LiveScreenState extends ConsumerState<LiveScreen> {
  static const _window = 240;
  final Map<String, ListQueue<FlSpot>> _series = {};
  String _selected = 'rpm';
  DateTime? _t0;
  DateTime? _lastAt;

  void _record(LiveSnapshot s) {
    final at = s.at;
    if (at == null || at == _lastAt) return;
    _lastAt = at;
    _t0 ??= at;
    final x = at.difference(_t0!).inMilliseconds / 1000;
    for (final e in s.values.entries) {
      final q = _series.putIfAbsent(e.key, ListQueue.new)..add(FlSpot(x, e.value));
      while (q.length > _window) {
        q.removeFirst();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final snap = ref.watch(liveProvider).value ?? LiveSnapshot.empty;
    _record(snap);
    final defs = [
      for (final d in kSignals)
        if (snap.values.containsKey(d.key)) d,
    ];
    final selDef = kSignalsByKey[_selected];
    final spots = _series[_selected]?.toList() ?? const <FlSpot>[];
    return Scaffold(
      appBar: AppBar(title: Text(l.navLive), actions: const [LinkBadge()]),
      body: defs.isEmpty
          ? EmptyState(l.liveNoData, icon: Icons.sensors)
          : CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(8, 16, 16, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8, bottom: 8),
                            child: Text('${selDef?.nameEs ?? _selected} (${selDef?.unit ?? ''})'),
                          ),
                          SizedBox(
                            height: 160,
                            child: spots.length < 2
                                ? const SizedBox.shrink()
                                : LineChart(
                                    LineChartData(
                                      gridData: const FlGridData(drawVerticalLine: false),
                                      titlesData: const FlTitlesData(
                                        topTitles: AxisTitles(),
                                        rightTitles: AxisTitles(),
                                        bottomTitles: AxisTitles(),
                                      ),
                                      borderData: FlBorderData(show: false),
                                      lineTouchData: const LineTouchData(enabled: false),
                                      lineBarsData: [
                                        LineChartBarData(
                                          spots: spots,
                                          dotData: const FlDotData(show: false),
                                          color: LbColors.seed,
                                        ),
                                      ],
                                    ),
                                    duration: Duration.zero,
                                  ),
                          ),
                          if (snap.at != null)
                            Padding(
                              padding: const EdgeInsets.only(left: 8, top: 4),
                              child: Text(
                                '${l.liveUpdated(timeOnly(snap.at!))}${snap.tripId != null ? ' · ${l.liveTripFuel}: ${n1(snap.tripFuelL)} L' : ''}',
                                style: Theme.of(context).textTheme.labelSmall?.copyWith(color: LbColors.muted),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  sliver: SliverGrid.builder(
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 200,
                      mainAxisExtent: 84,
                    ),
                    itemCount: defs.length,
                    itemBuilder: (context, i) {
                      final d = defs[i];
                      final v = snap.values[d.key]!;
                      final selected = d.key == _selected;
                      return Card(
                        margin: const EdgeInsets.all(4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(color: selected ? LbColors.seed : Colors.transparent),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () => setState(() => _selected = d.key),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: StatTile(label: d.nameEs, value: formatSignal(d, v), unit: d.unit),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
              ],
            ),
    );
  }
}

String formatSignal(SignalDef d, double v) {
  if (d.key == 'mil_on') return v >= 1 ? 'Sí' : 'No';
  if (d.scale >= 1) return n0(v);
  if (d.scale >= 0.1) return n1(v);
  return v.toStringAsFixed(2);
}
