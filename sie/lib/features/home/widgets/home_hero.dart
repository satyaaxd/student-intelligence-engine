import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/ui/app_button.dart';
import '../../../../shared/widgets/ui/app_card.dart';

class HomeHero extends StatelessWidget {
  const HomeHero({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 650;
        
        return AppCard(
      padding: EdgeInsets.zero,
      child: Container(
        constraints: const BoxConstraints(minHeight: 220),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: isDark 
                ? [AppColors.darkSurfaceTint.withValues(alpha: 0.5), AppColors.darkSurfaceTint.withValues(alpha: 0.1)] 
                : [AppColors.primary.withValues(alpha: 0.05), AppColors.primary.withValues(alpha: 0.01)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s32, vertical: AppSpacing.s24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Good evening,\nSivarathinam 👋',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s12),
                    Text(
                      'Let\'s find what\'s next for you.\nPersonalized opportunities, skill gaps, research ideas and more — all based on your profile.',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s24),
                    SizedBox(
                      width: 220,
                      child: AppButton(
                        label: 'Explore Opportunities →',
                        onPressed: () => context.go('/opportunities'),
                        variant: AppButtonVariant.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (!isCompact)
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                  child: SizedBox(
                    height: 220, // Provide explicit height
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Positioned(
                          right: -50,
                          bottom: -50,
                          child: Container(
                            width: 250,
                            height: 250,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.primary.withValues(alpha: 0.1),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 40,
                          top: 40,
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.secondary.withValues(alpha: 0.15),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 100,
                          bottom: 40,
                          child: Icon(
                            Icons.rocket_launch,
                            size: 80,
                            color: AppColors.primary.withValues(alpha: 0.8),
                          ),
                        ),
                        Positioned(
                          right: 60,
                          top: 80,
                          child: Icon(
                            Icons.auto_awesome,
                            size: 40,
                            color: AppColors.accent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
