import 'package:flutter/material.dart';
import 'sidebar.dart';
import 'top_header.dart';
import 'today_plan.dart';
import 'quick_action_card.dart';
import '../../core/theme/app_spacing.dart';

class AppShell extends StatelessWidget {
  final Widget child;
  final String currentRoute;

  const AppShell({
    super.key,
    required this.child,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktopLarge = screenWidth >= 1400;
    final isDesktopMedium = screenWidth >= 1100 && screenWidth < 1400;
    final isTablet = screenWidth >= 800 && screenWidth < 1100;
    final isMobile = screenWidth < 800;

    final showSidebar = !isMobile;
    final isSidebarCollapsed = isTablet;
    final showRightPanel = (isDesktopLarge || isDesktopMedium) && currentRoute == '/';
    
    double rightPanelWidth = 280;
    if (isDesktopLarge) {
      rightPanelWidth = 290;
    }

    return Scaffold(
      body: Row(
        children: [
          if (showSidebar) 
            Sidebar(currentRoute: currentRoute, isCollapsed: isSidebarCollapsed),
          Expanded(
            child: Column(
              children: [
                const TopHeader(),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: child,
                      ),
                      if (showRightPanel)
                        Container(
                          width: rightPanelWidth,
                          decoration: BoxDecoration(
                            border: Border(
                              left: BorderSide(
                                color: Theme.of(context).dividerTheme.color!,
                              ),
                            ),
                          ),
                          child: const RightPanel(),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: isMobile ? const BottomNavBar() : null,
    );
  }
}

class RightPanel extends StatelessWidget {
  const RightPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.s24),
      children: [
        const TodayPlan(),
        const SizedBox(height: AppSpacing.s32),
        Text(
          'QUICK ACTIONS',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: AppSpacing.s16),
        Row(
          children: [
            Expanded(child: const QuickActionCard(title: 'Analyze Resume', icon: Icons.document_scanner)),
            const SizedBox(width: AppSpacing.s8),
            Expanded(child: const QuickActionCard(title: 'Connect GitHub', icon: Icons.code)),
          ],
        ),
        const SizedBox(height: AppSpacing.s8),
        Row(
          children: [
            Expanded(child: const QuickActionCard(title: 'Set Career Goal', icon: Icons.flag)),
            const SizedBox(width: AppSpacing.s8),
            Expanded(child: const QuickActionCard(title: 'Ask AI', icon: Icons.auto_awesome)),
          ],
        ),
      ],
    );
  }
}

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Opps'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }
}
