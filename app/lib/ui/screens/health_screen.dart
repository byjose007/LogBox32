import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logbox/app/derived.dart';
import 'package:logbox/contract/rules.g.dart';
import 'package:logbox/domain/health.dart';
import 'package:logbox/ui/format.dart';
import 'package:logbox/ui/theme.dart';
import 'package:logbox/ui/widgets.dart';

class HealthScreen extends ConsumerWidget {
  const HealthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final h = ref.watch(healthProvider);
    String levelText(HealthLevel lv) => switch (lv) {
      HealthLevel.green => l.healthOk,
      HealthLevel.amber => l.healthWatch,
      HealthLevel.red => l.healthBad,
      HealthLevel.noData => l.healthNoData,
    };
    return Scaffold(
      appBar: AppBar(title: Text(l.healthTitle), actions: const [LinkBadge()]),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: ScoreRing(score: h.score.toDouble(), size: 140, label: l.healthScore),
            ),
          ),
          for (final s in h.systems)
            Card(
              child: ExpansionTile(
                shape: const Border(),
                leading: Icon(Icons.circle, color: LbColors.health(s.level)),
                title: Text(s.def.nameEs),
                subtitle: Text(levelText(s.level)),
                trailing: Text('${s.score.round()}/${s.def.weight}'),
                children: [
                  for (final r in s.openRules)
                    ListTile(
                      dense: true,
                      title: Text(kRules[r]?.titleEs ?? r),
                      subtitle: Text(kRules[r]?.actionEs ?? ''),
                      onTap: () => r == 'R-008'
                          ? context.push('/dtc')
                          : (r == 'R-020' || r == 'R-021')
                          ? context.push('/maintenance')
                          : context.push('/alerts'),
                    ),
                ],
              ),
            ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
