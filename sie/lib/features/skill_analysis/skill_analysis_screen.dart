import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../shared/widgets/ui/app_card.dart';
import '../../shared/widgets/ui/app_progress.dart';

class SkillAnalysisScreen extends StatefulWidget {
  const SkillAnalysisScreen({super.key});

  @override
  State<SkillAnalysisScreen> createState() => _SkillAnalysisScreenState();
}

class _SkillAnalysisScreenState extends State<SkillAnalysisScreen> {
  String _activeRole = 'AI Engineer';
  final List<String> _roles = ['AI Engineer', 'Security Engineer', 'Researcher', 'Product Manager'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Mock data for AI Engineer
    final strongSkills = [
      {'name': 'Python', 'progress': 0.90},
      {'name': 'Problem Solving', 'progress': 0.85},
    ];
    final developingSkills = [
      {'name': 'Machine Learning', 'progress': 0.75},
      {'name': 'Research & Paper Reading', 'progress': 0.70},
      {'name': 'Deep Learning', 'progress': 0.60},
    ];
    final gapSkills = [
      {'name': 'Cloud (AWS/GCP)', 'progress': 0.50},
      {'name': 'Model Deployment', 'progress': 0.40},
      {'name': 'System Design', 'progress': 0.35},
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Skill Gap Analysis', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Detailed breakdown of your capabilities versus market requirements.', style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
          const SizedBox(height: AppSpacing.s32),
          
          // Role Selector Header
          Row(
            children: [
              Text('Target Role:', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(width: AppSpacing.s16),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _roles.map((role) {
                      final isActive = _activeRole == role;
                      return Padding(
                        padding: const EdgeInsets.only(right: AppSpacing.s12),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              _activeRole = role;
                            });
                          },
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16, vertical: 8.0),
                            decoration: BoxDecoration(
                              color: isActive ? AppColors.primary : theme.colorScheme.surface,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isActive ? AppColors.primary : (theme.dividerTheme.color ?? Colors.transparent),
                              ),
                            ),
                            child: Text(
                              role,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: isActive ? Colors.white : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s32),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column: Skills Breakdown
              Expanded(
                flex: 7,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSkillCategory(
                      title: 'Strong Skills',
                      subtitle: 'You meet or exceed expectations in these areas.',
                      color: AppColors.success,
                      skills: strongSkills,
                      theme: theme,
                    ),
                    const SizedBox(height: AppSpacing.s24),
                    _buildSkillCategory(
                      title: 'Developing Skills',
                      subtitle: 'You are on track but require more hands-on experience.',
                      color: AppColors.accent,
                      skills: developingSkills,
                      theme: theme,
                    ),
                    const SizedBox(height: AppSpacing.s24),
                    _buildSkillCategory(
                      title: 'Skill Gaps',
                      subtitle: 'Critical areas needing immediate focus.',
                      color: AppColors.warning,
                      skills: gapSkills,
                      theme: theme,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.s24),
              // Right Column: Recommended Learning
              Expanded(
                flex: 4,
                child: AppCard(
                  padding: const EdgeInsets.all(AppSpacing.s24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.school, color: AppColors.primary),
                          const SizedBox(width: 8),
                          Text('Recommended Learning', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.s24),
                      _buildRecommendationItem(
                        title: 'Improve Model Deployment',
                        description: 'Learn Docker + FastAPI to serve ML models in production environments.',
                        priority: 'High',
                        theme: theme,
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: AppSpacing.s16),
                        child: Divider(height: 1),
                      ),
                      _buildRecommendationItem(
                        title: 'Improve System Design',
                        description: 'Study distributed systems fundamentals and data-intensive application architecture.',
                        priority: 'High',
                        theme: theme,
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: AppSpacing.s16),
                        child: Divider(height: 1),
                      ),
                      _buildRecommendationItem(
                        title: 'AWS/GCP Certifications',
                        description: 'Consider the AWS Certified Machine Learning Specialty or GCP Data Engineer track.',
                        priority: 'Medium',
                        theme: theme,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkillCategory({
    required String title,
    required String subtitle,
    required Color color,
    required List<Map<String, dynamic>> skills,
    required ThemeData theme,
  }) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 4),
          Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
          const SizedBox(height: AppSpacing.s20),
          ...skills.map((skill) {
            final progress = skill['progress'] as double;
            final name = skill['name'] as String;
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(name, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
                      Text('${(progress * 100).toInt()}%', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s8),
                  AppLinearProgress(
                    progress: progress,
                    color: color,
                    height: 8,
                    backgroundColor: theme.colorScheme.onSurface.withValues(alpha: 0.05),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildRecommendationItem({
    required String title,
    required String description,
    required String priority,
    required ThemeData theme,
  }) {
    final isHigh = priority == 'High';
    final badgeColor = isHigh ? AppColors.primary : AppColors.accent;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold, height: 1.3)),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: badgeColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(priority, style: theme.textTheme.labelSmall?.copyWith(color: badgeColor, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(description, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.7), height: 1.4)),
        const SizedBox(height: 12),
        InkWell(
          onTap: () {},
          child: Text('Explore resources →', style: theme.textTheme.labelMedium?.copyWith(color: AppColors.information, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}
