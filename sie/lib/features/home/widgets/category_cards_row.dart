import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/ui/app_card.dart';

class CategoryCardsRow extends StatelessWidget {
  const CategoryCardsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        
        int crossAxisCount;
        if (width >= 850) {
          crossAxisCount = 5;
        } else if (width >= 600) {
          crossAxisCount = 3;
        } else if (width >= 400) {
          crossAxisCount = 2;
        } else {
          crossAxisCount = 1;
        }

        final cards = _buildCards(context);

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: AppSpacing.s16,
            crossAxisSpacing: AppSpacing.s16,
            mainAxisExtent: 120, // Fixed optimal height for all cards
          ),
          itemCount: cards.length,
          itemBuilder: (context, index) => cards[index],
        );
      },
    );
  }

  List<Widget> _buildCards(BuildContext context) {
    return [
      const _CategoryCard(
        title: 'Internships',
        description: 'Find relevant internships',
        icon: Icons.work_outline,
        color: AppColors.primary,
        route: '/opportunities',
      ),
      const _CategoryCard(
        title: 'Jobs',
        description: 'Kickstart your career',
        icon: Icons.business_center_outlined,
        color: AppColors.accent,
        route: '/opportunities',
      ),
      const _CategoryCard(
        title: 'Hackathons',
        description: 'Build & compete',
        icon: Icons.emoji_events_outlined,
        color: AppColors.secondary,
        route: '/opportunities',
      ),
      const _CategoryCard(
        title: 'Research',
        description: 'Papers, ideas & more',
        icon: Icons.science_outlined,
        color: AppColors.information,
        route: '/research',
      ),
      const _CategoryCard(
        title: 'Startups',
        description: 'Explore & validate',
        icon: Icons.rocket_launch_outlined,
        color: AppColors.supporting,
        route: '/startups',
      ),
    ];
  }
}

class _CategoryCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String route;

  const _CategoryCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.s12),
      onTap: () => context.go(route),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.s8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              Icon(
                Icons.arrow_forward,
                size: 16,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  fontSize: 11,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
