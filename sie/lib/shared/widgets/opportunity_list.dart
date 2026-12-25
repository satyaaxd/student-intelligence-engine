import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../data/mock_data.dart';

class OpportunityList extends StatelessWidget {
  const OpportunityList({super.key});

  @override
  Widget build(BuildContext context) {
    final opportunities = MockData.topOpportunities;
    final theme = Theme.of(context);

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
                Text('TOP OPPORTUNITIES FOR YOU', style: theme.textTheme.titleSmall),
                Text(
                  'View all →',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.s16),
            ...opportunities.map((opp) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s16),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: theme.dividerTheme.color,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.business, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
                  ),
                  const SizedBox(width: AppSpacing.s16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(opp.title, style: theme.textTheme.titleSmall),
                        const SizedBox(height: 2),
                        Text(
                          '${opp.organization} · ${opp.location}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${opp.matchPercentage}% Match',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s8),
                  IconButton(
                    icon: Icon(Icons.bookmark_border, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
                    onPressed: () {},
                    constraints: const BoxConstraints(),
                    padding: EdgeInsets.zero,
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
