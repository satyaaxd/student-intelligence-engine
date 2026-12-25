import 'package:flutter/material.dart';
import '../../../core/theme/app_spacing.dart';

class UserMiniProfile extends StatelessWidget {
  final String name;
  final String academicYear;
  final String avatarUrl;

  const UserMiniProfile({
    super.key,
    required this.name,
    required this.academicYear,
    required this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              name,
              style: theme.textTheme.titleSmall,
            ),
            Text(
              academicYear,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
        const SizedBox(width: AppSpacing.s8),
        CircleAvatar(
          radius: 18,
          backgroundImage: NetworkImage(avatarUrl),
        ),
        const SizedBox(width: AppSpacing.s4),
        Icon(Icons.keyboard_arrow_down, size: 20, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
      ],
    );
  }
}
