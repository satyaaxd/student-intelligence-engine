import 'package:go_router/go_router.dart';

import '../core/widgets/app_shell.dart';
import '../features/discover/presentation/discover_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/research/presentation/research_screen.dart';
import '../features/skills/presentation/skills_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return AppShell(
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) {
            return const HomeScreen();
          },
        ),

        GoRoute(
          path: '/discover',
          builder: (context, state) {
            return const DiscoverScreen();
          },
        ),

        GoRoute(
          path: '/skills',
          builder: (context, state) {
            return const SkillsScreen();
          },
        ),

        GoRoute(
          path: '/research',
          builder: (context, state) {
            return const ResearchScreen();
          },
        ),
      ],
    ),
  ],
);