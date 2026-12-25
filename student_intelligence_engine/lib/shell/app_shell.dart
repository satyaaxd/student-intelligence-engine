import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../app/responsive.dart';
import '../core/constants/app_colors.dart';
import '../core/widgets/ui_components.dart';

class AppShell extends StatelessWidget {
  final Widget child;

  const AppShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Responsive(
        desktop: DesktopShell(child: child),
        tablet: DesktopShell(isCompact: true, child: child),
        mobile: MobileShell(child: child),
      ),
    );
  }
}

class DesktopShell extends StatelessWidget {
  final Widget child;
  final bool isCompact;

  const DesktopShell({super.key, required this.child, this.isCompact = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Sidebar(isCompact: isCompact),
        const VerticalDivider(width: 1),
        Expanded(
          child: Column(
            children: [
              const TopBar(),
              const Divider(height: 1),
              Expanded(child: child),
            ],
          ),
        ),
      ],
    );
  }
}

class MobileShell extends StatelessWidget {
  final Widget child;

  const MobileShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const TopBar(),
        const Divider(height: 1),
        Expanded(child: child),
        const BottomNavBar(),
      ],
    );
  }
}

class Sidebar extends StatelessWidget {
  final bool isCompact;

  const Sidebar({super.key, this.isCompact = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isCompact ? 80 : 250,
      color: Colors.transparent,
      child: GlassSurface(
        borderRadius: 0,
        padding: EdgeInsets.zero,
        child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                const Icon(LucideIcons.boxes, size: 28),
                if (!isCompact) ...[
                  const SizedBox(width: 12),
                  Text('SIE', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                ]
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _NavItem(icon: LucideIcons.layoutDashboard, label: 'Overview', route: '/dashboard', isCompact: isCompact),
                _NavItem(icon: LucideIcons.search, label: 'Reality Check', route: '/reality-check', isCompact: isCompact),
                _NavItem(icon: LucideIcons.compass, label: 'Opportunities', route: '/opportunities', isCompact: isCompact),
                _NavItem(icon: LucideIcons.flaskConical, label: 'Research', route: '/research', isCompact: isCompact),
                _NavItem(icon: LucideIcons.rocket, label: 'Hackathons', route: '/hackathons', isCompact: isCompact),
                _NavItem(icon: LucideIcons.briefcase, label: 'Internships', route: '/internships', isCompact: isCompact),
                _NavItem(icon: LucideIcons.building, label: 'Jobs', route: '/jobs', isCompact: isCompact),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                _NavItem(icon: LucideIcons.user, label: 'Profile', route: '/profile', isCompact: isCompact),
                _NavItem(icon: LucideIcons.settings, label: 'Settings', route: '/settings', isCompact: isCompact),
              ],
            ),
          ),
        ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String route;
  final bool isCompact;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.route,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final isSelected = location == route || (route != '/' && location.startsWith(route));
    final color = isSelected ? AppColors.textPrimary : AppColors.textSecondary;

    return InkWell(
      onTap: () => context.go(route),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: isCompact ? 0 : 12),
        margin: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accentSubtle : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: isCompact ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20),
            if (!isCompact) ...[
              const SizedBox(width: 12),
              Text(label, style: TextStyle(color: color, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500)),
            ]
          ],
        ),
      ),
    );
  }
}

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      borderRadius: 0,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: SizedBox(
        height: 64,
        child: Row(
        mainAxisAlignment: Responsive.isMobile(context) ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
        children: [
          if (Responsive.isMobile(context))
            Row(
              children: [
                const Icon(LucideIcons.boxes, size: 24),
                const SizedBox(width: 8),
                Text('SIE', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
          Row(
            children: [
              IconButton(
                icon: const Icon(LucideIcons.search, size: 20),
                onPressed: () => context.push('/search'),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(LucideIcons.bell, size: 20),
                onPressed: () {},
              ),
              const SizedBox(width: 16),
              const CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.border,
                child: Icon(LucideIcons.user, size: 16, color: AppColors.textSecondary),
              ),
            ],
          )
        ],
        ),
      ),
    );
  }
}

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    
    return BottomNavigationBar(
      currentIndex: _getIndex(location),
      onTap: (index) => _navigate(context, index),
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.textPrimary,
      unselectedItemColor: AppColors.textSecondary,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      elevation: 0,
      backgroundColor: AppColors.surface,
      items: const [
        BottomNavigationBarItem(icon: Icon(LucideIcons.layoutDashboard), label: 'Overview'),
        BottomNavigationBarItem(icon: Icon(LucideIcons.search), label: 'Check'),
        BottomNavigationBarItem(icon: Icon(LucideIcons.compass), label: 'Discover'),
        BottomNavigationBarItem(icon: Icon(LucideIcons.flaskConical), label: 'Research'),
        BottomNavigationBarItem(icon: Icon(LucideIcons.user), label: 'Profile'),
      ],
    );
  }

  int _getIndex(String location) {
    if (location.startsWith('/reality-check')) return 1;
    if (location.startsWith('/opportunities') || location.startsWith('/hackathons') || location.startsWith('/internships') || location.startsWith('/jobs')) return 2;
    if (location.startsWith('/research')) return 3;
    if (location.startsWith('/profile') || location.startsWith('/settings')) return 4;
    return 0; // dashboard
  }

  void _navigate(BuildContext context, int index) {
    switch (index) {
      case 0: context.go('/dashboard'); break;
      case 1: context.go('/reality-check'); break;
      case 2: context.go('/opportunities'); break;
      case 3: context.go('/research'); break;
      case 4: context.go('/profile'); break;
    }
  }
}
