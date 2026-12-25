import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../shared/widgets/ui/app_card.dart';

class StartupsScreen extends StatefulWidget {
  const StartupsScreen({super.key});

  @override
  State<StartupsScreen> createState() => _StartupsScreenState();
}

class _StartupsScreenState extends State<StartupsScreen> {
  String _activeTab = 'Trending';
  final List<String> _tabs = ['Trending', 'Market Gaps', 'Validate Idea'];
  final Set<String> _bookmarkedIds = {};

  final List<Map<String, dynamic>> _mockStartups = [
    {
      'id': '1',
      'name': 'OpenAI',
      'industry': 'AI',
      'location': 'San Francisco, USA',
      'tags': ['LLMs', 'Research', 'Productivity'],
      'description': 'An AI research and deployment company dedicated to ensuring that artificial general intelligence benefits all of humanity.',
    },
    {
      'id': '2',
      'name': 'Anthropic',
      'industry': 'AI',
      'location': 'San Francisco, USA',
      'tags': ['LLMs', 'Safety', 'Research'],
      'description': 'An AI safety and research company that\'s working to build reliable, interpretable, and steerable AI systems.',
    },
    {
      'id': '3',
      'name': 'Perplexity',
      'industry': 'Search',
      'location': 'San Francisco, USA',
      'tags': ['Search', 'AI', 'Research'],
      'description': 'An AI-powered search engine that answers queries using natural language predictive text capabilities, citing sources directly.',
    },
    {
      'id': '4',
      'name': 'Mistral AI',
      'industry': 'AI',
      'location': 'Paris, France',
      'tags': ['Open Source', 'LLMs', 'Enterprise AI'],
      'description': 'Building the most open and efficient large language models for enterprise deployment and developer empowerment.',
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
          Text('Startup Explorer', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Analyze trending companies and identify market opportunities.', style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
          const SizedBox(height: AppSpacing.s32),
          
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search companies, markets, ideas...',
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
                      borderSide: const BorderSide(color: AppColors.accent, width: 2),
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
                        color: isActive ? AppColors.accent : theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isActive ? AppColors.accent : (theme.dividerTheme.color ?? Colors.transparent),
                        ),
                      ),
                      child: Text(
                        tab,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: isActive ? theme.colorScheme.surface : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                          fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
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
            itemCount: _mockStartups.length,
            separatorBuilder: (context, index) => const SizedBox(height: AppSpacing.s16),
            itemBuilder: (context, index) {
              final item = _mockStartups[index];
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
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: AppColors.accent.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.rocket_launch, size: 28, color: AppColors.accent),
                        ),
                        const SizedBox(width: AppSpacing.s20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item['name'] as String, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, height: 1.2)),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Icon(Icons.category_outlined, size: 16, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                                  const SizedBox(width: 4),
                                  Text(item['industry'] as String, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.8), fontWeight: FontWeight.w600)),
                                  const SizedBox(width: 12),
                                  Icon(Icons.location_city, size: 16, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                                  const SizedBox(width: 4),
                                  Text(item['location'] as String, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.s16),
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
                          iconSize: 28,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s16),
                    Text(
                      item['description'] as String,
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
                            foregroundColor: AppColors.accent,
                            side: const BorderSide(color: AppColors.accent),
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text('View Profile', style: TextStyle(fontWeight: FontWeight.w600)),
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
