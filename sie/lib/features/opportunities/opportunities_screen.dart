import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../shared/widgets/ui/app_card.dart';

class OpportunitiesScreen extends StatefulWidget {
  const OpportunitiesScreen({super.key});

  @override
  State<OpportunitiesScreen> createState() => _OpportunitiesScreenState();
}

class _OpportunitiesScreenState extends State<OpportunitiesScreen> {
  String _activeTab = 'All';
  final List<String> _tabs = ['All', 'Internships', 'Jobs', 'Hackathons'];
  final Set<String> _bookmarkedIds = {};

  final List<Map<String, dynamic>> _mockOpportunities = [
    {
      'id': '1',
      'title': 'AI Research Intern',
      'organization': 'Google',
      'location': 'Bengaluru, India',
      'match': 94,
      'type': 'Internships',
      'color': AppColors.success,
      'description': 'Work closely with our core AI team to research and implement novel architectures for multi-modal large language models.',
    },
    {
      'id': '2',
      'title': 'Security Engineer Intern',
      'organization': 'Microsoft',
      'location': 'Remote',
      'match': 88,
      'type': 'Internships',
      'color': AppColors.accent,
      'description': 'Help secure the next generation of cloud infrastructure. Experience with Python, Go, and network security required.',
    },
    {
      'id': '3',
      'title': 'GenAI Hackathon 2026',
      'organization': 'Unstop',
      'location': 'Online',
      'match': 82,
      'type': 'Hackathons',
      'color': AppColors.information,
      'description': 'Build the next unicorn using generative AI. 48-hour online hackathon with \$50k in prizes and recruiter visibility.',
    },
    {
      'id': '4',
      'title': 'Junior Machine Learning Engineer',
      'organization': 'Anthropic',
      'location': 'San Francisco, USA',
      'match': 75,
      'type': 'Jobs',
      'color': AppColors.warning,
      'description': 'Full-time position focused on constitutional AI and making models helpful, honest, and harmless.',
    }
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    final filteredList = _activeTab == 'All' 
        ? _mockOpportunities 
        : _mockOpportunities.where((o) => o['type'] == _activeTab).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Opportunities', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Discover opportunities matched to your profile.', style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
          const SizedBox(height: AppSpacing.s32),
          
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search roles, companies, or locations...',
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
                      borderSide: const BorderSide(color: AppColors.primary, width: 2),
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
                  icon: const Icon(Icons.tune),
                  onPressed: () {},
                  tooltip: 'Filters',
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
                        color: isActive ? AppColors.primary : theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isActive ? AppColors.primary : (theme.dividerTheme.color ?? Colors.transparent),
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
          
          if (filteredList.isEmpty)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.s48),
              child: Center(
                child: Column(
                  children: [
                    Icon(Icons.search_off, size: 48, color: theme.colorScheme.onSurface.withValues(alpha: 0.2)),
                    const SizedBox(height: AppSpacing.s16),
                    Text('No opportunities found for "$_activeTab"', style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
                  ],
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredList.length,
              separatorBuilder: (context, index) => const SizedBox(height: AppSpacing.s16),
              itemBuilder: (context, index) {
                final opp = filteredList[index];
                final id = opp['id'] as String;
                final isBookmarked = _bookmarkedIds.contains(id);
                final color = opp['color'] as Color;
                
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
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.business, size: 28, color: theme.colorScheme.onSurface.withValues(alpha: 0.4)),
                          ),
                          const SizedBox(width: AppSpacing.s20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(opp['title'] as String, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(Icons.apartment, size: 16, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                                    const SizedBox(width: 4),
                                    Text(opp['organization'] as String, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.8), fontWeight: FontWeight.w500)),
                                    const SizedBox(width: 12),
                                    Icon(Icons.location_on_outlined, size: 16, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                                    const SizedBox(width: 4),
                                    Text(opp['location'] as String, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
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
                        opp['description'] as String,
                        style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.7), height: 1.5),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: AppSpacing.s24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.auto_awesome, size: 16, color: color),
                                const SizedBox(width: 6),
                                Text('${opp['match']}% Match', style: theme.textTheme.labelLarge?.copyWith(color: color, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                            child: const Text('View Details', style: TextStyle(fontWeight: FontWeight.w600)),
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
