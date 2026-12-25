import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../shell/app_shell.dart';
import '../features/onboarding/pages/welcome_page.dart';
import '../features/dashboard/pages/dashboard_page.dart';
import '../features/reality_check/pages/idea_input_page.dart';
import '../features/reality_check/pages/idea_understanding_page.dart';
import '../features/reality_check/pages/research_loading_page.dart';
import '../features/reality_check/pages/reality_report_page.dart';
import '../features/opportunities/pages/opportunities_page.dart';
import '../features/opportunities/pages/opportunity_detail_page.dart';
import '../features/research/pages/research_page.dart';
import '../features/profile/pages/profile_page.dart';
import '../features/settings/pages/settings_page.dart';
import '../features/search/pages/search_page.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();
final shellNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const WelcomePage(),
    ),
    ShellRoute(
      navigatorKey: shellNavigatorKey,
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: '/dashboard',
          builder: (context, state) => const DashboardPage(),
        ),
        GoRoute(
          path: '/search',
          builder: (context, state) => const SearchPage(),
        ),
        GoRoute(
          path: '/reality-check',
          builder: (context, state) => const IdeaInputPage(),
          routes: [
            GoRoute(
              path: 'confirm',
              builder: (context, state) => const IdeaUnderstandingPage(),
            ),
            GoRoute(
              path: 'research',
              builder: (context, state) => const ResearchLoadingPage(),
            ),
            GoRoute(
              path: 'report',
              builder: (context, state) => const RealityReportPage(),
            ),
          ]
        ),
        GoRoute(
          path: '/opportunities',
          builder: (context, state) => const OpportunitiesPage(title: 'Opportunities'),
          routes: [
            GoRoute(
              path: ':id',
              builder: (context, state) => OpportunityDetailPage(id: state.pathParameters['id']!),
            ),
          ]
        ),
        GoRoute(
          path: '/hackathons',
          builder: (context, state) => const OpportunitiesPage(title: 'Hackathons', typeFilter: 'Hackathon'),
        ),
        GoRoute(
          path: '/internships',
          builder: (context, state) => const OpportunitiesPage(title: 'Internships', typeFilter: 'Internship'),
        ),
        GoRoute(
          path: '/jobs',
          builder: (context, state) => const OpportunitiesPage(title: 'Jobs', typeFilter: 'Job'),
        ),
        GoRoute(
          path: '/research',
          builder: (context, state) => const ResearchPage(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfilePage(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsPage(),
        ),
      ],
    ),
  ],
);