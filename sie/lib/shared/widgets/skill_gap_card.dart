import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

class SkillGapCard extends StatelessWidget {
  const SkillGapCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final skills = [
      {'name': 'Python', 'progress': 0.9},
      {'name': 'Machine Learning', 'progress': 0.75},
      {'name': 'Deep Learning', 'progress': 0.6},
      {'name': 'Model Deployment', 'progress': 0.4},
      {'name': 'System Design', 'progress': 0.35},
    ];

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('SKILL GAP ANALYSIS', style: theme.textTheme.titleSmall),
                    const SizedBox(height: 2),
                    Text(
                      'See what you\'re missing for your target opportunities.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    border: Border.all(color: theme.dividerTheme.color!),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('AI Engineer', style: theme.textTheme.labelSmall),
                      const SizedBox(width: 4),
                      Icon(Icons.keyboard_arrow_down, size: 14, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s24),
            ...skills.map((skill) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s16),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      skill['name'] as String,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: skill['progress'] as double,
                        backgroundColor: theme.dividerTheme.color,
                        color: AppColors.secondary,
                        minHeight: 8,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s16),
                  SizedBox(
                    width: 40,
                    child: Text(
                      '${((skill['progress'] as double) * 100).toInt()}%',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
