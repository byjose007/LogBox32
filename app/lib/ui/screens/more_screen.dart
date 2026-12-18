import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:logbox/ui/format.dart';
import 'package:logbox/ui/widgets.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Widget item(IconData i, String t, String path) => Card(
      child: ListTile(
        leading: Icon(i),
        title: Text(t),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push(path),
      ),
    );
    return Scaffold(
      appBar: AppBar(title: Text(l.moreTitle), actions: const [LinkBadge()]),
      body: ListView(
        children: [
          item(Icons.error_outline, l.dtcTitle, '/dtc'),
          item(Icons.notifications_outlined, l.alertsTitle, '/alerts'),
          item(Icons.build_outlined, l.maintTitle, '/maintenance'),
          item(Icons.local_gas_station_outlined, l.costsTitle, '/costs'),
          item(Icons.settings_outlined, l.settingsTitle, '/settings'),
        ],
      ),
    );
  }
}
