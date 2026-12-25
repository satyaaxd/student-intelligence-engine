import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

class Sidebar extends StatelessWidget {
  final String currentRoute;
  final bool isCollapsed;

  const Sidebar({
    super.key,
    required this.currentRoute,
    this.isCollapsed = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isCollapsed ? 80 : 210,
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(
          right: BorderSide(
            color: Theme.of(context).dividerTheme.color!,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.s24),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.school, color: Colors.white, size: 20),
                ),
                if (!isCollapsed) ...[
                  const SizedBox(width: AppSpacing.s16),
                  Expanded(
                    child: Text(
                      'Student Intelligence Engine',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s16),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s8),
              children: [
                _NavItem(
                  icon: Icons.dashboard_outlined,
                  activeIcon: Icons.dashboard,
                  label: 'Home',
                  route: '/',
                  currentRoute: currentRoute,
                  isCollapsed: isCollapsed,
                ),
                _NavItem(
                  icon: Icons.work_outline,
                  activeIcon: Icons.work,
                  label: 'Opportunities',
                  route: '/opportunities',
                  currentRoute: currentRoute,
                  isCollapsed: isCollapsed,
                ),
                _NavItem(
                  icon: Icons.science_outlined,
                  activeIcon: Icons.science,
                  label: 'Research',
                  route: '/research',
                  currentRoute: currentRoute,
                  isCollapsed: isCollapsed,
                ),
                _NavItem(
                  icon: Icons.rocket_launch_outlined,
                  activeIcon: Icons.rocket_launch,
                  label: 'Startups',
                  route: '/startups',
                  currentRoute: currentRoute,
                  isCollapsed: isCollapsed,
                ),
                _NavItem(
                  icon: Icons.analytics_outlined,
                  activeIcon: Icons.analytics,
                  label: 'Skill Analysis',
                  route: '/skill-analysis',
                  currentRoute: currentRoute,
                  isCollapsed: isCollapsed,
                ),
                _NavItem(
                  icon: Icons.person_outline,
                  activeIcon: Icons.person,
                  label: 'My Profile',
                  route: '/profile',
                  currentRoute: currentRoute,
                  isCollapsed: isCollapsed,
                ),
                _NavItem(
                  icon: Icons.auto_awesome_outlined,
                  activeIcon: Icons.auto_awesome,
                  label: 'AI Assistant',
                  route: '/ai-assistant',
                  currentRoute: currentRoute,
                  isCollapsed: isCollapsed,
                  accentColor: AppColors.primary,
                ),
              ],
            ),
          ),
          if (!isCollapsed)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.s24),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.s16),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Keep learning\nKeep building\nKeep growing',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String route;
  final String currentRoute;
  final bool isCollapsed;
  final Color? accentColor;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.route,
    required this.currentRoute,
    required this.isCollapsed,
    this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = currentRoute == route;
    final theme = Theme.of(context);
    final color = isActive
        ? (accentColor ?? theme.primaryColor)
        : theme.colorScheme.onSurface.withValues(alpha: 0.7);

    return InkWell(
      onTap: () => context.go(route),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: AppSpacing.s16,
          horizontal: isCollapsed ? 0 : AppSpacing.s16,
        ),
        margin: const EdgeInsets.only(bottom: AppSpacing.s4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: isActive ? (accentColor?.withValues(alpha: 0.1) ?? theme.primaryColor.withValues(alpha: 0.1)) : Colors.transparent,
        ),
        child: Row(
          mainAxisAlignment: isCollapsed ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            Icon(isActive ? activeIcon : icon, color: color, size: 22),
            if (!isCollapsed) ...[
              const SizedBox(width: AppSpacing.s16),
              Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: color,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
