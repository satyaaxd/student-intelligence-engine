import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class SkillGapAnalysis extends StatelessWidget {
  const SkillGapAnalysis({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Skill Gap Analysis',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildTab('AI Engineer', true),
                const SizedBox(width: 8),
                _buildTab('Security Engineer', false),
                const SizedBox(width: 8),
                _buildTab('Researcher', false),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildSkillRow('Python', 0.85, AppColors.secondary),
          const SizedBox(height: 16),
          _buildSkillRow('Machine Learning', 0.40, AppColors.error),
          const SizedBox(height: 16),
          _buildSkillRow('Deep Learning', 0.20, AppColors.error),
          const SizedBox(height: 16),
          _buildSkillRow('Model Deployment', 0.10, AppColors.error),
          const SizedBox(height: 16),
          _buildSkillRow('System Design', 0.60, AppColors.warning),
          const SizedBox(height: 16),
          _buildSkillRow('Cloud', 0.50, AppColors.warning),
          const SizedBox(height: 16),
          _buildSkillRow('Research & Paper Reading', 0.80, AppColors.secondary),
          const SizedBox(height: 16),
          _buildSkillRow('Problem Solving', 0.90, AppColors.secondary),
        ],
      ),
    );
  }

  Widget _buildTab(String label, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary.withValues(alpha: 0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isActive ? AppColors.primary : AppColors.border,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
          color: isActive ? AppColors.primary : AppColors.textSecondary,
        ),
      ),
    );
  }

  Widget _buildSkillRow(String skill, double progress, Color color) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            skill,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: AppColors.border,
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 32,
                child: Text(
                  '${(progress * 100).toInt()}%',
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
