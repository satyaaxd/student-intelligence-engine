import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/mock_data.dart';

class StartupExplorerCard extends StatelessWidget {
  const StartupExplorerCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final startups = MockData.startups;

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
                Text('STARTUP EXPLORER', style: theme.textTheme.titleSmall),
                Icon(Icons.search, size: 20, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
              ],
            ),
            const SizedBox(height: AppSpacing.s16),
            ...startups.map((startup) => Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.s16),
              padding: const EdgeInsets.all(AppSpacing.s16),
              decoration: BoxDecoration(
                border: Border.all(color: theme.dividerTheme.color!),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.supporting.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        startup.companyName[0],
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: AppColors.supporting,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          startup.companyName,
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${startup.industry} · ${startup.location}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.s4),
                        Wrap(
                          spacing: 4,
                          children: startup.tags.map((tag) => Text(
                            '#$tag',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: AppColors.primary.withValues(alpha: 0.8),
                              fontSize: 10,
                            ),
                          )).toList(),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 12, color: theme.colorScheme.onSurface.withValues(alpha: 0.3)),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}
