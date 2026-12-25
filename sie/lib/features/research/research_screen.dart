import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../shared/widgets/ui/app_card.dart';

class ResearchScreen extends StatefulWidget {
  const ResearchScreen({super.key});

  @override
  State<ResearchScreen> createState() => _ResearchScreenState();
}

class _ResearchScreenState extends State<ResearchScreen> {
  String _activeTab = 'Recommended';
  final List<String> _tabs = ['Recommended', 'Latest', 'Trending', 'By Topic'];
  final Set<String> _bookmarkedIds = {};

  final List<Map<String, dynamic>> _mockResearch = [
    {
      'id': '1',
      'title': 'Vision-Language Models for Real-World Applications',
      'source': 'arXiv',
      'year': '2024',
      'tags': ['Computer Vision', 'Multimodal AI', 'LLMs'],
      'relevance': 92,
      'abstract': 'This paper explores the integration of visual and textual representations to create robust models capable of reasoning in complex, real-world environments without task-specific fine-tuning.',
    },
    {
      'id': '2',
      'title': 'Adversarial Attacks in Deep Learning',
      'source': 'IEEE',
      'year': '2024',
      'tags': ['Cybersecurity', 'Adversarial ML', 'Deep Learning'],
      'relevance': 85,
      'abstract': 'We present a comprehensive taxonomy of adversarial attacks targeting deep learning systems in production, focusing on black-box methodologies and defending strategies.',
    },
    {
      'id': '3',
      'title': 'Efficient LLM Inference on Edge Devices',
      'source': 'arXiv',
      'year': '2024',
      'tags': ['LLMs', 'Edge AI', 'Model Optimization'],
      'relevance': 84,
      'abstract': 'By combining dynamic quantization and structural pruning, we demonstrate a 4x improvement in inference speed on resource-constrained mobile hardware with minimal perplexity degradation.',
    },
    {
      'id': '4',
      'title': 'Federated Learning for Privacy-Preserving Healthcare AI',
      'source': 'Nature Machine Intelligence',
      'year': '2023',
      'tags': ['Federated Learning', 'Healthcare', 'Privacy'],
      'relevance': 78,
      'abstract': 'A novel federated learning framework that enables multi-institutional medical imaging classification without exchanging patient data, preserving strict data sovereignty constraints.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Research Explorer', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Discover cutting-edge research tailored to your focus areas.', style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
          const SizedBox(height: AppSpacing.s32),
          
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search papers, authors, or topics...',
                    prefixIcon: Icon(Icons.search, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
                    filled: true,
                    fillColor: theme.colorScheme.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: theme.dividerTheme.color ?? Colors.transparent),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: theme.dividerTheme.color ?? Colors.transparent),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.information, width: 2),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s16),
              Container(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: theme.dividerTheme.color ?? Colors.transparent),
                ),
                child: IconButton(
                  icon: const Icon(Icons.filter_list),
                  onPressed: () {},
                  tooltip: 'Advanced Filters',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s24),
          
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _tabs.map((tab) {
                final isActive = _activeTab == tab;
                return Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.s12),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        _activeTab = tab;
                      });
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s20, vertical: 8.0),
                      decoration: BoxDecoration(
                        color: isActive ? AppColors.information : theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isActive ? AppColors.information : (theme.dividerTheme.color ?? Colors.transparent),
                        ),
                      ),
                      child: Text(
                        tab,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: isActive ? Colors.white : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                          fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AppSpacing.s24),
          
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _mockResearch.length,
            separatorBuilder: (context, index) => const SizedBox(height: AppSpacing.s16),
            itemBuilder: (context, index) {
              final item = _mockResearch[index];
              final id = item['id'] as String;
              final isBookmarked = _bookmarkedIds.contains(id);
              final tags = item['tags'] as List<String>;
              
              return AppCard(
                padding: const EdgeInsets.all(AppSpacing.s24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: AppColors.information.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.article, size: 24, color: AppColors.information),
                        ),
                        const SizedBox(width: AppSpacing.s20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item['title'] as String, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, height: 1.3)),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Icon(Icons.account_balance, size: 16, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                                  const SizedBox(width: 4),
                                  Text('${item['source']} · ${item['year']}', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.8), fontWeight: FontWeight.w500)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.s16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.success.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text('${item['relevance']}% Match', style: theme.textTheme.labelMedium?.copyWith(color: AppColors.success, fontWeight: FontWeight.bold)),
                            ),
                            const SizedBox(height: 8),
                            IconButton(
                              icon: Icon(
                                isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                                color: isBookmarked ? AppColors.primary : theme.colorScheme.onSurface.withValues(alpha: 0.4),
                              ),
                              onPressed: () {
                                setState(() {
                                  if (isBookmarked) {
                                    _bookmarkedIds.remove(id);
                                  } else {
                                    _bookmarkedIds.add(id);
                                  }
                                });
                              },
                              iconSize: 26,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s16),
                    Text(
                      item['abstract'] as String,
                      style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.7), height: 1.5),
                    ),
                    const SizedBox(height: AppSpacing.s20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: tags.map((t) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(t, style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.8))),
                            )).toList(),
                          ),
                        ),
                        const SizedBox(width: 16),
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.information,
                            side: const BorderSide(color: AppColors.information),
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text('Read Abstract', style: TextStyle(fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
