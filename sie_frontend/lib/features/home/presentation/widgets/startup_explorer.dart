import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class StartupExplorer extends StatelessWidget {
  const StartupExplorer({super.key});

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Startup Explorer',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              Container(
                width: 150,
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, size: 14, color: AppColors.textMuted),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Search startups...',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildTab('Trending', true),
                const SizedBox(width: 8),
                _buildTab('Market Gaps', false),
                const SizedBox(width: 8),
                _buildTab('Validate Idea', false),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildStartupRow(
            'Anthropic',
            'AI / ML',
            'San Francisco, CA',
            ['GenAI', 'LLMs', 'Safety'],
            Icons.rocket,
          ),
          const Divider(height: 32),
          _buildStartupRow(
            'Wiz',
            'Cybersecurity',
            'New York, NY',
            ['Cloud Security', 'Enterprise'],
            Icons.security,
          ),
          const Divider(height: 32),
          _buildStartupRow(
            'Hugging Face',
            'Open Source AI',
            'Brooklyn, NY',
            ['Community', 'Models', 'NLP'],
            Icons.emoji_emotions,
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String label, bool isActive) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 13,
        fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
        color: isActive ? AppColors.textPrimary : AppColors.textSecondary,
      ),
    );
  }

  Widget _buildStartupRow(String company, String category, String location, List<String> tags, IconData icon) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Icon(icon, size: 24, color: AppColors.warning),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                company,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    '$category • $location',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: tags.map((t) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Text(
                    t,
                    style: const TextStyle(
                      fontSize: 10,
                      color: AppColors.textMuted,
                    ),
                  ),
                )).toList(),
              ),
            ],
          ),
        ),
        const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textMuted),
      ],
    );
  }
}
