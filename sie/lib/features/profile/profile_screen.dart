import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../shared/widgets/ui/app_card.dart';
import '../../shared/widgets/ui/app_tag.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _activeTab = 'Profile Overview';
  final List<String> _tabs = ['Profile Overview', 'Skills', 'Projects', 'Experience', 'Academic'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.s24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Header
          AppCard(
            padding: const EdgeInsets.all(AppSpacing.s32),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.primary.withValues(alpha: 0.2), width: 4),
                  ),
                  child: const Icon(Icons.person, size: 60, color: AppColors.primary),
                ),
                const SizedBox(width: AppSpacing.s32),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Sivarathinam', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                          ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.edit, size: 16),
                            label: const Text('Edit Profile'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text('2nd Year B.Tech Computer Science & Engineering', style: theme.textTheme.titleMedium?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 4),
                      Text('Rajalakshmi Engineering College', style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s24),
          
          // Metrics Row
          Row(
            children: [
              Expanded(child: _buildMetricCard('8.4', 'CGPA', Icons.grade, theme)),
              const SizedBox(width: AppSpacing.s16),
              Expanded(child: _buildMetricCard('6', 'Projects', Icons.code, theme)),
              const SizedBox(width: AppSpacing.s16),
              Expanded(child: _buildMetricCard('2', 'Hackathons', Icons.emoji_events, theme)),
              const SizedBox(width: AppSpacing.s16),
              Expanded(child: _buildMetricCard('4', 'Certifications', Icons.workspace_premium, theme)),
            ],
          ),
          const SizedBox(height: AppSpacing.s32),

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
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: isActive ? AppColors.primary : theme.colorScheme.onSurface.withValues(alpha: 0.6),
                            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (isActive)
                          Container(width: 40, height: 3, color: AppColors.primary)
                        else
                          const SizedBox(height: 3),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: AppSpacing.s24),

          // Tab Content
          if (_activeTab == 'Profile Overview') _buildOverviewTab(theme)
          else _buildPlaceholderTab(theme),
        ],
      ),
    );
  }

  Widget _buildMetricCard(String value, String label, IconData icon, ThemeData theme) {
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s24, horizontal: AppSpacing.s16),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 28),
          const SizedBox(height: AppSpacing.s12),
          Text(value, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(label, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
        ],
      ),
    );
  }

  Widget _buildOverviewTab(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  AppCard(
                    padding: const EdgeInsets.all(AppSpacing.s24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('About Me', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: AppSpacing.s16),
                        Text(
                          'Passionate computer science student with a strong focus on artificial intelligence and cybersecurity. I enjoy building practical applications and researching new methodologies for robust machine learning models.',
                          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.7), height: 1.6),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s24),
                  AppCard(
                    padding: const EdgeInsets.all(AppSpacing.s24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Career Goals', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: AppSpacing.s16),
                        _buildGoalItem('AI Engineer', AppColors.primary, theme),
                        const SizedBox(height: AppSpacing.s12),
                        _buildGoalItem('Security Engineer', AppColors.accent, theme),
                        const SizedBox(height: AppSpacing.s12),
                        _buildGoalItem('Researcher', AppColors.information, theme),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.s24),
            Expanded(
              flex: 1,
              child: AppCard(
                padding: const EdgeInsets.all(AppSpacing.s24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Interests', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: AppSpacing.s20),
                    const Wrap(
                      spacing: AppSpacing.s8,
                      runSpacing: AppSpacing.s12,
                      children: [
                        AppTag(label: 'AI', color: AppColors.primary),
                        AppTag(label: 'Cybersecurity', color: AppColors.accent),
                        AppTag(label: 'Computer Vision', color: AppColors.information),
                        AppTag(label: 'Startups', color: AppColors.success),
                        AppTag(label: 'Product Development', color: AppColors.warning),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s32),
                    Text('Contact Info', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: AppSpacing.s20),
                    _buildContactItem(Icons.email, 'siva@example.com', theme),
                    const SizedBox(height: AppSpacing.s12),
                    _buildContactItem(Icons.link, 'github.com/siva', theme),
                    const SizedBox(height: AppSpacing.s12),
                    _buildContactItem(Icons.link, 'linkedin.com/in/siva', theme),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGoalItem(String title, Color color, ThemeData theme) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 12),
        Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildContactItem(IconData icon, String text, ThemeData theme) {
    return Row(
      children: [
        Icon(icon, size: 20, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
        const SizedBox(width: 12),
        Text(text, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.8))),
      ],
    );
  }

  Widget _buildPlaceholderTab(ThemeData theme) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.s48),
      child: Center(
        child: Column(
          children: [
            Icon(Icons.construction, color: theme.colorScheme.onSurface.withValues(alpha: 0.2), size: 64),
            const SizedBox(height: AppSpacing.s24),
            Text('$_activeTab Content', style: theme.textTheme.headlineSmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.5))),
            const SizedBox(height: AppSpacing.s8),
            Text('This section will be populated with detailed data.', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.4))),
          ],
        ),
      ),
    );
  }
}
