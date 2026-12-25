import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 800;
        final horizontalPadding = isDesktop ? 64.0 : 24.0;

        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            isDesktop ? 64 : 40,
            horizontalPadding,
            80,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Skills Intelligence',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  letterSpacing: -1.0,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Understand your strengths and identify the skills that can unlock better opportunities.',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 64),
              const Text(
                '68',
                style: TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.w300,
                  color: AppColors.textPrimary,
                  height: 1.0,
                  letterSpacing: -2.0,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'OVERALL SKILL INDEX',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 48),
              const Divider(),
              const SizedBox(height: 48),
              const Text(
                'SKILL DISTRIBUTION',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 32),
              _buildSkillBar(label: 'Flutter', value: 82),
              const SizedBox(height: 20),
              _buildSkillBar(label: 'Dart', value: 78),
              const SizedBox(height: 20),
              _buildSkillBar(label: 'Python', value: 68),
              const SizedBox(height: 20),
              _buildSkillBar(label: 'Data Structures', value: 55),
              const SizedBox(height: 20),
              _buildSkillBar(label: 'System Design', value: 42),
              const SizedBox(height: 48),
              const Divider(),
              const SizedBox(height: 48),
              const Text(
                'PRIMARY SKILL GAP',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: AppColors.warning,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Machine Learning',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Why this matters:\nImproving this skill could unlock more AI and research opportunities. It is currently blocking 7 high-match opportunities.',
                style: TextStyle(
                  fontSize: 15,
                  color: AppColors.textSecondary,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 24),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                ),
                child: const Text(
                  'Review ML basics →',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSkillBar({required String label, required int value}) {
    Color barColor = AppColors.textPrimary;
    if (value < 50) barColor = AppColors.warning;
    if (value > 80) barColor = AppColors.success;

    return Row(
      children: [
        SizedBox(
          width: 140,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        Expanded(
          child: Row(
            children: [
              Expanded(
                flex: value,
                child: Container(
                  height: 4,
                  color: barColor,
                ),
              ),
              Expanded(
                flex: 100 - value,
                child: Container(
                  height: 4,
                  color: AppColors.border,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        SizedBox(
          width: 40,
          child: Text(
            '$value',
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textMuted,
            ),
          ),
        ),
      ],
    );
  }
}
