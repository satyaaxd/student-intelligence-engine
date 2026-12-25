import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/ui/app_card.dart';
import '../../../../shared/widgets/ui/app_tag.dart';

class MyProfileSection extends StatefulWidget {
  const MyProfileSection({super.key});

  @override
  State<MyProfileSection> createState() => _MyProfileSectionState();
}

class _MyProfileSectionState extends State<MyProfileSection> {
  String _activeTab = 'Overview';
  final List<String> _tabs = ['Overview', 'Skills', 'Projects', 'Experience', 'Academic'];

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
              Text('My Profile', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              InkWell(
                onTap: () => context.go('/profile'),
                child: Text('Edit Profile →', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _tabs.map((tab) => _buildTab(tab, theme)).toList(),
            ),
          ),
          const SizedBox(height: AppSpacing.s24),
          if (_activeTab == 'Overview') _buildOverview(theme)
          else _buildPlaceholderTab(theme),
        ],
      ),
    );
  }

  Widget _buildTab(String label, ThemeData theme) {
    final isActive = _activeTab == label;
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.s8),
      child: InkWell(
        onTap: () {
          setState(() {
            _activeTab = label;
          });
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16, vertical: AppSpacing.s8),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primary.withValues(alpha: 0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isActive ? AppColors.primary.withValues(alpha: 0.3) : theme.dividerTheme.color ?? Colors.transparent,
            ),
          ),
          child: Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: isActive ? AppColors.primary : theme.colorScheme.onSurface.withValues(alpha: 0.7),
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOverview(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.primary.withValues(alpha: 0.2),
              child: const Icon(Icons.person, size: 32, color: AppColors.primary),
            ),
            const SizedBox(width: AppSpacing.s16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sivarathinam', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 2),
                  Text('2nd Year CSE Student', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.primary)),
                  const SizedBox(height: 2),
                  Text('Rajalakshmi Engineering College', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s24),
        Container(
          padding: const EdgeInsets.all(AppSpacing.s16),
          decoration: BoxDecoration(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: _buildMetricItem('8.4', 'CGPA', theme)),
                  Container(width: 1, height: 40, color: theme.dividerTheme.color),
                  Expanded(child: _buildMetricItem('6', 'Projects', theme)),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.s12),
                child: Divider(height: 1),
              ),
              Row(
                children: [
                  Expanded(child: _buildMetricItem('2', 'Hackathons', theme)),
                  Container(width: 1, height: 40, color: theme.dividerTheme.color),
                  Expanded(child: _buildMetricItem('4', 'Certifications', theme)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.s24),
        Text('Interests', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: AppSpacing.s12),
        Wrap(
          spacing: AppSpacing.s8,
          runSpacing: AppSpacing.s8,
          children: [
            const AppTag(label: 'AI', color: AppColors.primary),
            const AppTag(label: 'Cybersecurity', color: AppColors.accent),
            const AppTag(label: 'Computer Vision', color: AppColors.information),
            const AppTag(label: 'Startups', color: AppColors.success),
            const AppTag(label: 'Product Development', color: AppColors.warning),
          ],
        ),
      ],
    );
  }
  
  Widget _buildPlaceholderTab(ThemeData theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s32),
        child: Column(
          children: [
            Icon(Icons.construction, color: theme.colorScheme.onSurface.withValues(alpha: 0.2), size: 40),
            const SizedBox(height: AppSpacing.s16),
            Text('$_activeTab Details', style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.5))),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricItem(String value, String label, ThemeData theme) {
    return Column(
      children: [
        Text(value, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
      ],
    );
  }
}
