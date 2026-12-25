import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/ui/app_card.dart';

class StartupExplorerSection extends StatefulWidget {
  const StartupExplorerSection({super.key});

  @override
  State<StartupExplorerSection> createState() => _StartupExplorerSectionState();
}

class _StartupExplorerSectionState extends State<StartupExplorerSection> {
  String _activeTab = 'Trending';
  final List<String> _tabs = ['Trending', 'Market Gaps', 'Validate Idea'];
  final Set<String> _bookmarkedIds = {};

  final List<Map<String, dynamic>> _mockStartups = [
    {
      'id': '1',
      'name': 'OpenAI',
      'location': 'AI · San Francisco, USA',
      'tags': ['LLMs', 'Research', 'Productivity'],
    },
    {
      'id': '2',
      'name': 'Anthropic',
      'location': 'AI · San Francisco, USA',
      'tags': ['LLMs', 'Safety', 'Research'],
    },
    {
      'id': '3',
      'name': 'Perplexity',
      'location': 'AI · San Francisco, USA',
      'tags': ['Search', 'AI', 'Research'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Startup Explorer', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              InkWell(
                onTap: () => context.go('/startups'),
                child: Text('View all →', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s20),
          
          // Search Field
          TextField(
            decoration: InputDecoration(
              hintText: 'Search company, market, or idea...',
              prefixIcon: Icon(Icons.search, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
              filled: true,
              fillColor: theme.colorScheme.onSurface.withValues(alpha: 0.05),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
            ),
          ),
          const SizedBox(height: AppSpacing.s20),

          // Tabs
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          tab,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: isActive ? AppColors.primary : theme.colorScheme.onSurface.withValues(alpha: 0.6),
                            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        if (isActive)
                          Container(width: 24, height: 2, color: AppColors.primary)
                        else
                          const SizedBox(height: 2),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AppSpacing.s20),

          // Startup Items
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _mockStartups.length,
            separatorBuilder: (context, index) => const Divider(height: AppSpacing.s24),
            itemBuilder: (context, index) {
              final item = _mockStartups[index];
              final id = item['id'] as String;
              final isBookmarked = _bookmarkedIds.contains(id);
              final tags = item['tags'] as List<String>;

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.accent.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.rocket_launch, color: AppColors.accent, size: 20),
                  ),
                  const SizedBox(width: AppSpacing.s16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['name'] as String, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text(item['location'] as String, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: tags.map((t) => Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(t, style: theme.textTheme.labelSmall?.copyWith(fontSize: 10, color: theme.colorScheme.onSurface.withValues(alpha: 0.7))),
                          )).toList(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s12),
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
                    iconSize: 22,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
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
