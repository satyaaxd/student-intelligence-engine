import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/ui/app_card.dart';
import '../../../../shared/widgets/ui/app_progress.dart';

class SkillGapSection extends StatefulWidget {
  const SkillGapSection({super.key});

  @override
  State<SkillGapSection> createState() => _SkillGapSectionState();
}

class _SkillGapSectionState extends State<SkillGapSection> {
  String _activeRole = 'AI Engineer';
  final List<String> _roles = ['AI Engineer', 'Security Engineer', 'Researcher'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Mock data based on selected role
    final List<Map<String, dynamic>> skills = _activeRole == 'AI Engineer' ? [
      {'name': 'Python', 'progress': 0.90},
      {'name': 'Machine Learning', 'progress': 0.75},
      {'name': 'Deep Learning', 'progress': 0.60},
      {'name': 'Model Deployment', 'progress': 0.40},
      {'name': 'System Design', 'progress': 0.35},
      {'name': 'Cloud (AWS/GCP)', 'progress': 0.50},
      {'name': 'Research & Paper Reading', 'progress': 0.70},
      {'name': 'Problem Solving', 'progress': 0.85},
    ] : [
      {'name': 'Example Skill 1', 'progress': 0.5},
      {'name': 'Example Skill 2', 'progress': 0.8},
    ];

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Skill Gap Analysis', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              InkWell(
                onTap: () => context.go('/skill-analysis'),
                child: Text('View Details →', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text('See what you\'re missing for your target opportunities.', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
          const SizedBox(height: AppSpacing.s20),
          
          // Role Selector
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: _roles.map((role) {
                final isActive = _activeRole == role;
                return Expanded(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _activeRole = role;
                      });
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s8),
                      decoration: BoxDecoration(
                        color: isActive ? AppColors.primary : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        role,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: isActive ? Colors.white : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                          fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AppSpacing.s24),
          
          // Skills List
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: skills.length,
            separatorBuilder: (context, index) => const SizedBox(height: AppSpacing.s16),
            itemBuilder: (context, index) {
              final skill = skills[index];
              final progress = skill['progress'] as double;
              final name = skill['name'] as String;
              
              Color barColor;
              if (progress >= 0.8) {
                barColor = AppColors.success; // Mint
              } else if (progress >= 0.6) {
                barColor = AppColors.accent; // Yellow
              } else if (progress >= 0.4) {
                barColor = AppColors.information; // Cyan/Yellow
              } else {
                barColor = AppColors.warning; // Coral
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(name, style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500)),
                      Text('${(progress * 100).toInt()}%', style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s8),
                  AppLinearProgress(
                    progress: progress,
                    color: barColor,
                    height: 6,
                    backgroundColor: theme.colorScheme.onSurface.withValues(alpha: 0.05),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
