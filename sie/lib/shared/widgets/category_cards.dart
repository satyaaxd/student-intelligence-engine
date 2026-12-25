import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

class CategoryCardsRow extends StatelessWidget {
  const CategoryCardsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _CategoryCard(
            title: 'Internships',
            description: 'Find relevant internships',
            icon: Icons.work,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: AppSpacing.s16),
        Expanded(
          child: _CategoryCard(
            title: 'Jobs',
            description: 'Kickstart your career',
            icon: Icons.business_center,
            color: AppColors.secondary,
          ),
        ),
        const SizedBox(width: AppSpacing.s16),
        Expanded(
          child: _CategoryCard(
            title: 'Hackathons',
            description: 'Build & compete',
            icon: Icons.code,
            color: AppColors.information,
          ),
        ),
        const SizedBox(width: AppSpacing.s16),
        Expanded(
          child: _CategoryCard(
            title: 'Research',
            description: 'Papers, ideas & more',
            icon: Icons.science,
            color: AppColors.accent,
            iconColor: Colors.black87,
          ),
        ),
        const SizedBox(width: AppSpacing.s16),
        Expanded(
          child: _CategoryCard(
            title: 'Startups',
            description: 'Explore & validate',
            icon: Icons.rocket_launch,
            color: AppColors.supporting,
          ),
        ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final Color iconColor;

  const _CategoryCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, size: 20, color: iconColor),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 12,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s16),
              Text(
                title,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.s4),
              Text(
                description,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
