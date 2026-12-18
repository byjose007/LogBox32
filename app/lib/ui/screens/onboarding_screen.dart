import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:logbox/app/providers.dart';
import 'package:logbox/services/location.dart';
import 'package:logbox/services/notifications.dart';
import 'package:logbox/ui/format.dart';
import 'package:logbox/ui/theme.dart';
import 'package:permission_handler/permission_handler.dart';

/// Bienvenida y permisos (Bluetooth, ubicación, notificaciones).
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final Map<String, bool> _granted = {};

  Future<void> _bluetooth() async {
    final ok = Platform.isAndroid
        ? (await [Permission.bluetoothScan, Permission.bluetoothConnect].request()).values.every((s) => s.isGranted)
        : (await Permission.bluetooth.request()).isGranted;
    setState(() => _granted['bt'] = ok);
  }

  Future<void> _location() async {
    var ok = await ensureLocationPermission();
    if (ok) ok = (await Permission.locationAlways.request()).isGranted || ok;
    setState(() => _granted['loc'] = ok);
  }

  Future<void> _notifications() async {
    final sink = ref.read(alertSinkProvider);
    final ok = sink is! LocalAlertSink || await sink.requestPermission();
    setState(() => _granted['notif'] = ok);
  }

  Widget _row(String key, IconData icon, String title, String why, Future<void> Function() onTap) {
    final ok = _granted[key] ?? false;
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(why),
        trailing: ok
            ? const Icon(Icons.check_circle, color: LbColors.ok)
            : FilledButton.tonal(onPressed: onTap, child: Text(context.l10n.grant)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 24),
          children: [
            const Padding(
              padding: EdgeInsets.all(20),
              child: Icon(Icons.speed, size: 64, color: LbColors.seed),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(l.welcomeTitle, style: Theme.of(context).textTheme.headlineMedium),
            ),
            Padding(padding: const EdgeInsets.all(20), child: Text(l.welcomeBody)),
            _row('bt', Icons.bluetooth, l.permBluetooth, l.permBluetoothWhy, _bluetooth),
            _row('loc', Icons.location_on_outlined, l.permLocation, l.permLocationWhy, _location),
            _row('notif', Icons.notifications_outlined, l.permNotifications, l.permNotificationsWhy, _notifications),
            Padding(
              padding: const EdgeInsets.all(20),
              child: FilledButton(
                onPressed: () async {
                  await ref.read(dbProvider).setSetting('onboarded', 'true');
                  if (context.mounted) context.go('/pair');
                },
                child: Text(l.continueLabel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
