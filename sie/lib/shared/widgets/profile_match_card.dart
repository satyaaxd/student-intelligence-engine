import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

class ProfileMatchCard extends StatelessWidget {
  const ProfileMatchCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('YOUR PROFILE MATCH', style: theme.textTheme.titleSmall),
            const SizedBox(height: AppSpacing.s32),
            SizedBox(
              height: 160,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: 50,
                      startDegreeOffset: -90,
                      sections: [
                        PieChartSectionData(
                          color: AppColors.primary,
                          value: 30,
                          showTitle: false,
                          radius: 12,
                        ),
                        PieChartSectionData(
                          color: AppColors.secondary,
                          value: 25,
                          showTitle: false,
                          radius: 12,
                        ),
                        PieChartSectionData(
                          color: AppColors.information,
                          value: 20,
                          showTitle: false,
                          radius: 12,
                        ),
                        PieChartSectionData(
                          color: AppColors.accent,
                          value: 12,
                          showTitle: false,
                          radius: 12,
                        ),
                        PieChartSectionData(
                          color: theme.dividerTheme.color,
                          value: 13,
                          showTitle: false,
                          radius: 12,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '87%',
                        style: theme.textTheme.displayMedium?.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      Text(
                        'Match',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.s32),
            _LegendItem(color: AppColors.primary, label: 'Skills Match'),
            const SizedBox(height: AppSpacing.s8),
            _LegendItem(color: AppColors.secondary, label: 'Interest Match'),
            const SizedBox(height: AppSpacing.s8),
            _LegendItem(color: AppColors.information, label: 'Academic Match'),
            const SizedBox(height: AppSpacing.s8),
            _LegendItem(color: AppColors.accent, label: 'Goal Alignment'),
            const SizedBox(height: AppSpacing.s32),
            Container(
              padding: const EdgeInsets.all(AppSpacing.s16),
              decoration: BoxDecoration(
                color: AppColors.secondary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'You\'re well positioned for\nAI & Cybersecurity roles!',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.secondary,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: AppSpacing.s8),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}
