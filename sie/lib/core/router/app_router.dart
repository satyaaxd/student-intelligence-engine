import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/home_screen.dart';
import '../../features/opportunities/opportunities_screen.dart';
import '../../features/research/research_screen.dart';
import '../../features/startups/startups_screen.dart';
import '../../features/skill_analysis/skill_analysis_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/ai_assistant/ai_assistant_screen.dart';
import '../../shared/widgets/app_shell.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return AppShell(currentRoute: state.uri.toString(), child: child, );
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/opportunities',
          builder: (context, state) => const OpportunitiesScreen(),
        ),
        GoRoute(
          path: '/research',
          builder: (context, state) => const ResearchScreen(),
        ),
        GoRoute(
          path: '/startups',
          builder: (context, state) => const StartupsScreen(),
        ),
        GoRoute(
          path: '/skill-analysis',
          builder: (context, state) => const SkillAnalysisScreen(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfileScreen(),
        ),
        GoRoute(
          path: '/ai-assistant',
          builder: (context, state) => const AiAssistantScreen(),
        ),
      ],
    ),
  ],
);
