import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:logbox/app/providers.dart';
import 'package:logbox/app/router.dart';
import 'package:logbox/data/db/database.dart';
import 'package:logbox/l10n/gen/app_localizations.dart';
import 'package:logbox/l10n/gen/app_localizations_es.dart';
import 'package:logbox/services/background.dart';
import 'package:logbox/services/notifications.dart';
import 'package:logbox/ui/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es');
  final l = AppLocalizationsEs();
  final db = AppDatabase();
  final sink = LocalAlertSink(l.notifChannel);
  await sink.init();
  BackgroundKeeper.init(channelName: l.bgTitle);
  await db.pruneSamples(90);
  final onboarded = await db.getSetting('onboarded') == 'true';
  final vehicle = await db.activeVehicle();
  final initial = !onboarded ? '/welcome' : (vehicle?.bleRemoteId == null ? '/pair' : '/home');
  runApp(
    ProviderScope(
      overrides: [
        dbProvider.overrideWithValue(db),
        alertSinkProvider.overrideWithValue(sink),
        bgTextsProvider.overrideWithValue((title: l.bgTitle, text: l.bgText)),
      ],
      child: LogBoxApp(router: buildRouter(initial: initial)),
    ),
  );
}

class LogBoxApp extends ConsumerWidget {
  const LogBoxApp({required this.router, super.key});
  final GoRouter router;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Arranca el enlace (reconexión automática al equipo vinculado).
    ref.watch(linkProvider);
    return MaterialApp.router(
      title: 'LogBox',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      darkTheme: buildTheme(),
      themeMode: ThemeMode.dark,
      locale: const Locale('es', 'EC'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
    );
  }
}
