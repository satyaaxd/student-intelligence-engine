import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import 'widgets/research_search.dart';

class ResearchScreen extends StatelessWidget {
  const ResearchScreen({super.key});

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
                'Research Intelligence',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  letterSpacing: -1.0,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Explore ideas, papers and research opportunities tailored to you.',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 48),
              const ResearchSearch(),
              const SizedBox(height: 64),
              const Text(
                'RESEARCH AREAS',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 24),
              const Divider(),
              _buildAreaList(
                title: 'Artificial Intelligence',
                papers: '12.4K',
                active: true,
              ),
              const Divider(),
              _buildAreaList(
                title: 'Cybersecurity',
                papers: '8.2K',
              ),
              const Divider(),
              _buildAreaList(
                title: 'Blockchain',
                papers: '5.7K',
              ),
              const Divider(),
              _buildAreaList(
                title: 'Healthcare Tech',
                papers: '14.8K',
              ),
              const Divider(),
              const SizedBox(height: 64),
              const Text(
                'RECENT INTELLIGENCE & GAPS',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 24),
              _buildIntelligenceItem(
                title: 'Idea Validation: LLMs in Education',
                description:
                    'Your idea overlaps with 42 recent papers. A potential gap exists in evaluating long-term retention metrics for multi-modal agents.',
                action: 'View report',
              ),
              const SizedBox(height: 32),
              _buildIntelligenceItem(
                title: 'Emerging Area: Differential Privacy',
                description:
                    'Significant uptick in citations over the last month. 3 new research labs have opened relevant positions.',
                action: 'Explore area',
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAreaList({
    required String title,
    required String papers,
    bool active = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (active) ...[
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                  color: active ? AppColors.textPrimary : AppColors.textSecondary,
                ),
              ),
            ],
          ),
          Text(
            '$papers papers',
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIntelligenceItem({
    required String title,
    required String description,
    required String action,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          style: const TextStyle(
            fontSize: 15,
            color: AppColors.textSecondary,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
          ),
          child: Text(
            '$action →',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}