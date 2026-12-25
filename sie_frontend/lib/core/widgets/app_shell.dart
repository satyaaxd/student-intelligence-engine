import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_colors.dart';

class _NavItem {
  final String label;
  final IconData icon;
  final String route;

  const _NavItem({
    required this.label,
    required this.icon,
    required this.route,
  });
}

const _navItems = [
  _NavItem(label: 'Home', icon: Icons.dashboard_outlined, route: '/'),
  _NavItem(label: 'Opportunities', icon: Icons.explore_outlined, route: '/discover'),
  _NavItem(label: 'Research', icon: Icons.science_outlined, route: '/research'),
  _NavItem(label: 'Startups', icon: Icons.rocket_launch_outlined, route: '/startups'),
  _NavItem(label: 'Skill Analysis', icon: Icons.analytics_outlined, route: '/skills'),
  _NavItem(label: 'My Profile', icon: Icons.person_outline, route: '/profile'),
  _NavItem(label: 'AI Assistant', icon: Icons.auto_awesome_outlined, route: '/ai'),
];

class AppShell extends StatelessWidget {
  final Widget child;

  const AppShell({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 800;
        final isTablet = constraints.maxWidth >= 800 && constraints.maxWidth < 1100;

        if (isMobile) {
          return Scaffold(
            appBar: _buildMobileAppBar(context),
            body: child,
            bottomNavigationBar: _buildBottomNav(context),
          );
        }

        return Scaffold(
          body: Row(
            children: [
              _buildSidebar(context, isTablet: isTablet),
              Expanded(
                child: Column(
                  children: [
                    _buildTopBar(context),
                    Expanded(
                      child: child,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  PreferredSizeWidget _buildMobileAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1.0),
        child: Container(color: AppColors.border, height: 1.0),
      ),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Icon(Icons.bolt, size: 16, color: AppColors.background),
          ),
          const SizedBox(width: 8),
          const Text(
            'SIE',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textSecondary),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
        Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(
            color: AppColors.surfaceElevated,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.person_outline_rounded, color: AppColors.textPrimary, size: 16),
        ),
        const SizedBox(width: 16),
      ],
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    final currentPath = GoRouterState.of(context).uri.path;
    
    // Fallback for missing routes
    int currentIndex = _navItems.indexWhere((item) => item.route == currentPath);
    if (currentIndex == -1) currentIndex = 0;
    
    // Truncate list for mobile to avoid overflow
    final mobileNavItems = _navItems.take(4).toList();
    if (currentIndex >= 4) currentIndex = 0;

    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          context.go(mobileNavItems[index].route);
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.background,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 11),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 11),
        elevation: 0,
        items: mobileNavItems.map((item) {
          return BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Icon(item.icon, size: 20),
            ),
            label: item.label,
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSidebar(BuildContext context, {required bool isTablet}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: isTablet ? 80 : 250,
      decoration: const BoxDecoration(
        color: AppColors.sidebar,
        border: Border(
          right: BorderSide(
            color: AppColors.border,
          ),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(isTablet ? 20 : 24, 24, 24, 32),
              child: _buildLogo(isTablet: isTablet),
            ),
            if (!isTablet) ...[
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'MAIN MENU',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
            ..._navItems.map((item) => _buildNavigationItem(
                  context,
                  item: item,
                  isTablet: isTablet,
                )),
            const Spacer(),
            if (!isTablet)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Unlock Pro',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Get personalized career coaching and interview prep.',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(
                          child: Text(
                            'Upgrade Now',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.background,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo({required bool isTablet}) {
    return Row(
      mainAxisAlignment: isTablet ? MainAxisAlignment.center : MainAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(6),
          ),
          child: const Icon(Icons.bolt, size: 20, color: AppColors.background),
        ),
        if (!isTablet) ...[
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SIE',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                  letterSpacing: -0.5,
                  height: 1.0,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Student Intelligence',
                style: TextStyle(
                  fontSize: 10,
                  color: AppColors.textMuted,
                  height: 1.0,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildNavigationItem(
    BuildContext context, {
    required _NavItem item,
    required bool isTablet,
  }) {
    final currentPath = GoRouterState.of(context).uri.path;
    final bool isSelected = currentPath == item.route;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isTablet ? 12 : 16, vertical: 2),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () {
            context.go(item.route);
          },
          child: Container(
            decoration: BoxDecoration(
              color: isSelected ? AppColors.surfaceElevated : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 0 : 12,
              vertical: isTablet ? 12 : 10,
            ),
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: isTablet ? MainAxisAlignment.center : MainAxisAlignment.start,
              children: [
                Icon(
                  item.icon,
                  size: 20,
                  color: isSelected ? AppColors.primary : AppColors.textMuted,
                ),
                if (!isTablet) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                        color: isSelected ? AppColors.textPrimary : AppColors.textSecondary,
                      ),
                    ),
                  ),
                  if (isSelected)
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 32),
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(
          bottom: BorderSide(
            color: AppColors.border,
          ),
        ),
      ),
      child: Row(
        children: [
          // Search Field
          Expanded(
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, size: 18, color: AppColors.textMuted),
                  SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search opportunities, companies, research papers, startups...',
                        hintStyle: TextStyle(color: AppColors.textMuted, fontSize: 13),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                      style: TextStyle(color: AppColors.textPrimary, fontSize: 13),
                    ),
                  ),
                  const Icon(Icons.keyboard_command_key, size: 14, color: AppColors.textMuted),
                  SizedBox(width: 2),
                  Text('K', style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 32),
          // Actions
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(
              Icons.notifications_none_rounded,
              color: AppColors.textSecondary,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Container(height: 24, width: 1, color: AppColors.border),
          const SizedBox(width: 16),
          // Profile
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.surfaceElevated,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.border),
                ),
                child: const Icon(
                  Icons.person,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sivarathinam',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    '2nd Year CSE',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              const Icon(Icons.keyboard_arrow_down, size: 16, color: AppColors.textMuted),
            ],
          ),
        ],
      ),
    );
  }
}