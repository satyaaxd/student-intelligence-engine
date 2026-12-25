import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ResearchExplorer extends StatelessWidget {
  const ResearchExplorer({super.key});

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
                'Research Explorer',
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
                        'Search papers...',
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
                _buildTab('Recommended', true),
                const SizedBox(width: 8),
                _buildTab('Latest', false),
                const SizedBox(width: 8),
                _buildTab('Trending', false),
                const SizedBox(width: 8),
                _buildTab('By Topic', false),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildPaperRow(
            'Attention Is All You Need',
            'NeurIPS',
            '2017',
            ['Deep Learning', 'Transformers'],
            '98%',
          ),
          const Divider(height: 32),
          _buildPaperRow(
            'Generative Adversarial Nets',
            'NeurIPS',
            '2014',
            ['Machine Learning', 'GANs'],
            '92%',
          ),
          const Divider(height: 32),
          _buildPaperRow(
            'BERT: Pre-training of Deep Bidirectional Transformers',
            'NAACL',
            '2019',
            ['NLP', 'Language Models'],
            '88%',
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

  Widget _buildPaperRow(String title, String source, String year, List<String> topics, String relevance) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.border),
          ),
          child: const Icon(Icons.description, size: 20, color: AppColors.info),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    '$source • $year',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  ...topics.map((t) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      '#$t',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  )),
                ],
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              relevance,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.secondary,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Match',
              style: TextStyle(
                fontSize: 10,
                color: AppColors.textMuted,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
