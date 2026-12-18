import 'package:flutter/material.dart';
import 'package:logbox/domain/health.dart';

abstract final class LbColors {
  static const seed = Color(0xFF2F80ED);
  static const ok = Color(0xFF34C759);
  static const warn = Color(0xFFFFB020);
  static const bad = Color(0xFFFF453A);
  static const muted = Color(0xFF8E8E93);

  static Color severity(int s) => switch (s) {
    >= 4 => bad,
    3 => const Color(0xFFFF7A1A),
    2 => warn,
    _ => seed,
  };

  static Color health(HealthLevel l) => switch (l) {
    HealthLevel.green => ok,
    HealthLevel.amber => warn,
    HealthLevel.red => bad,
    HealthLevel.noData => muted,
  };

  static Color score(double s) => s >= 80 ? ok : (s >= 50 ? warn : bad);
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: LbColors.seed, brightness: Brightness.dark);
  return ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFF0E1116),
    cardTheme: CardThemeData(
      color: const Color(0xFF171B22),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    ),
    appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF0E1116), centerTitle: false),
    navigationBarTheme: const NavigationBarThemeData(backgroundColor: Color(0xFF12161C)),
    inputDecorationTheme: const InputDecorationTheme(border: OutlineInputBorder()),
  );
}
