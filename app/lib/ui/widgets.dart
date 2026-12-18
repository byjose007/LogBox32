import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logbox/app/providers.dart';
import 'package:logbox/ble/device_link.dart';
import 'package:logbox/ui/format.dart';
import 'package:logbox/ui/theme.dart';

/// Indicador del enlace con el equipo para la barra superior.
class LinkBadge extends ConsumerWidget {
  const LinkBadge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final link = ref.watch(linkProvider);
    final info = ref.watch(liveProvider).value?.info;
    final l = context.l10n;
    final (Color color, String text) = switch (link.state) {
      LinkState.connected when link.mode == LinkMode.demo => (LbColors.warn, l.linkDemo),
      LinkState.connected when info != null && !info.elmConnected => (LbColors.warn, l.elmMissing),
      LinkState.connected when info != null && !info.ecuAwake => (LbColors.ok, l.ecuAsleep),
      LinkState.connected => (LbColors.ok, l.linkConnected),
      LinkState.connecting => (LbColors.warn, l.linkConnecting),
      LinkState.disconnected => (LbColors.muted, l.linkDisconnected),
    };
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 10, color: color),
          const SizedBox(width: 6),
          Text(text, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.trailing});
  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 18, 16, 6),
    child: Row(
      children: [
        Expanded(child: Text(text, style: Theme.of(context).textTheme.titleMedium)),
        ?trailing,
      ],
    ),
  );
}

class StatTile extends StatelessWidget {
  const StatTile({required this.label, required this.value, super.key, this.unit = '', this.color});
  final String label;
  final String value;
  final String unit;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: t.labelSmall?.copyWith(color: LbColors.muted),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: value,
                style: t.titleLarge?.copyWith(color: color, fontFeatures: const [FontFeature.tabularFigures()]),
              ),
              if (unit.isNotEmpty)
                TextSpan(
                  text: ' $unit',
                  style: t.labelMedium?.copyWith(color: LbColors.muted),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Anillo de puntuación 0–100.
class ScoreRing extends StatelessWidget {
  const ScoreRing({required this.score, super.key, this.size = 96, this.label});
  final double score;
  final double size;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final c = LbColors.score(score);
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: score / 100,
              strokeWidth: 8,
              color: c,
              backgroundColor: c.withValues(alpha: 0.15),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(score.round().toString(), style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: c)),
              if (label != null) Text(label!, style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
        ],
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState(this.text, {super.key, this.icon = Icons.inbox_outlined});
  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(32),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 40, color: LbColors.muted),
        const SizedBox(height: 8),
        Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(color: LbColors.muted),
        ),
      ],
    ),
  );
}

void showSnack(BuildContext context, String text) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

/// Ejecuta una acción con el equipo mostrando el error, si lo hay.
Future<T?> guarded<T>(BuildContext context, Future<T> Function() f) async {
  try {
    return await f();
  } on CommandException catch (e) {
    if (context.mounted) showSnack(context, context.l10n.errorGeneric(e.message));
  } on Object catch (e) {
    if (context.mounted) showSnack(context, context.l10n.errorGeneric('$e'));
  }
  return null;
}
