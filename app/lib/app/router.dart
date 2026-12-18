import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:logbox/ui/format.dart';
import 'package:logbox/ui/screens/alerts_screen.dart';
import 'package:logbox/ui/screens/costs_screen.dart';
import 'package:logbox/ui/screens/dtc_screen.dart';
import 'package:logbox/ui/screens/health_screen.dart';
import 'package:logbox/ui/screens/home_screen.dart';
import 'package:logbox/ui/screens/live_screen.dart';
import 'package:logbox/ui/screens/maintenance_screen.dart';
import 'package:logbox/ui/screens/more_screen.dart';
import 'package:logbox/ui/screens/onboarding_screen.dart';
import 'package:logbox/ui/screens/pair_screen.dart';
import 'package:logbox/ui/screens/settings_screen.dart';
import 'package:logbox/ui/screens/trips_screen.dart';

GoRouter buildRouter({required String initial}) => GoRouter(
  initialLocation: initial,
  routes: [
    GoRoute(path: '/welcome', builder: (_, _) => const OnboardingScreen()),
    GoRoute(path: '/pair', builder: (_, _) => const PairScreen()),
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => _Shell(shell: shell),
      branches: [
        StatefulShellBranch(
          routes: [GoRoute(path: '/home', builder: (_, _) => const HomeScreen())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/live', builder: (_, _) => const LiveScreen())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/trips', builder: (_, _) => const TripsScreen())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/health', builder: (_, _) => const HealthScreen())],
        ),
        StatefulShellBranch(
          routes: [GoRoute(path: '/more', builder: (_, _) => const MoreScreen())],
        ),
      ],
    ),
    GoRoute(
      path: '/trips/:id',
      builder: (_, s) => TripDetailScreen(id: int.parse(s.pathParameters['id']!)),
    ),
    GoRoute(path: '/alerts', builder: (_, _) => const AlertsScreen()),
    GoRoute(
      path: '/alerts/:id',
      builder: (_, s) => AlertDetailScreen(id: int.parse(s.pathParameters['id']!)),
    ),
    GoRoute(path: '/dtc', builder: (_, _) => const DtcScreen()),
    GoRoute(path: '/maintenance', builder: (_, _) => const MaintenanceScreen()),
    GoRoute(path: '/costs', builder: (_, _) => const CostsScreen()),
    GoRoute(path: '/settings', builder: (_, _) => const SettingsScreen()),
  ],
);

class _Shell extends StatelessWidget {
  const _Shell({required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: l.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.speed_outlined),
            selectedIcon: const Icon(Icons.speed),
            label: l.navLive,
          ),
          NavigationDestination(
            icon: const Icon(Icons.route_outlined),
            selectedIcon: const Icon(Icons.route),
            label: l.navTrips,
          ),
          NavigationDestination(
            icon: const Icon(Icons.favorite_outline),
            selectedIcon: const Icon(Icons.favorite),
            label: l.navHealth,
          ),
          NavigationDestination(icon: const Icon(Icons.more_horiz), label: l.navMore),
        ],
      ),
    );
  }
}
