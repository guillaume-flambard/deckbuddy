import 'package:go_router/go_router.dart';
import 'screens/dashboard.dart';
import 'screens/games.dart';
import 'screens/captures.dart';
import 'screens/settings.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) => child,
      routes: [
        GoRoute(
          path: '/',
          pageBuilder:
              (context, state) =>
                  const NoTransitionPage(child: DashboardScreen()),
        ),
        GoRoute(
          path: '/games',
          pageBuilder:
              (context, state) => const NoTransitionPage(child: GamesScreen()),
        ),
        GoRoute(
          path: '/captures',
          pageBuilder:
              (context, state) =>
                  const NoTransitionPage(child: CapturesScreen()),
        ),
        GoRoute(
          path: '/settings',
          pageBuilder:
              (context, state) =>
                  const NoTransitionPage(child: SettingsScreen()),
        ),
      ],
    ),
  ],
);
