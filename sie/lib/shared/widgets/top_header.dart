import 'package:flutter/material.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/mock_data.dart';
import '../../main.dart' as import_main;
import 'ui/app_search_bar.dart';
import 'ui/user_mini_profile.dart';

class TopHeader extends StatelessWidget {
  const TopHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = MockData.currentProfile;
    final theme = Theme.of(context);

    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s24),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(
          bottom: BorderSide(
            color: theme.dividerTheme.color!,
          ),
        ),
      ),
      child: Row(
        children: [
          const Expanded(
            flex: 2,
            child: AppSearchBar(),
          ),
          const Spacer(),
          IconButton(
            icon: Icon(theme.brightness == Brightness.dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              import_main.themeController.toggleTheme();
            },
          ),
          const SizedBox(width: AppSpacing.s8),
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
          const SizedBox(width: AppSpacing.s16),
          UserMiniProfile(
            name: profile.name,
            academicYear: profile.academicYear,
            avatarUrl: profile.avatarUrl,
          ),
        ],
      ),
    );
  }
}
