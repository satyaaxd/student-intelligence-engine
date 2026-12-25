import 'package:flutter/material.dart';
import '../../core/theme/app_spacing.dart';
import 'widgets/home_hero.dart';
import 'widgets/category_cards_row.dart';
import 'widgets/intelligence_row.dart';
import 'widgets/my_profile_section.dart';
import 'widgets/skill_gap_section.dart';
import 'widgets/research_explorer_section.dart';
import 'widgets/startup_explorer_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 800;
        
        return SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.s24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHero(),
              const SizedBox(height: AppSpacing.s16),
              const CategoryCardsRow(),
              const SizedBox(height: 20),
              const IntelligenceRow(),
              const SizedBox(height: AppSpacing.s24),
              _buildLowerGrid(isMobile),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLowerGrid(bool isMobile) {
    if (isMobile) {
      return const Column(
        children: [
          MyProfileSection(),
          SizedBox(height: AppSpacing.s16),
          SkillGapSection(),
          SizedBox(height: AppSpacing.s16),
          ResearchExplorerSection(),
          SizedBox(height: AppSpacing.s16),
          StartupExplorerSection(),
        ],
      );
    }

    // Tablet and Desktop use the same 2x2 balanced grid
    return const Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: MyProfileSection()),
              SizedBox(width: AppSpacing.s16),
              Expanded(child: SkillGapSection()),
            ],
        ),
        SizedBox(height: AppSpacing.s16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: ResearchExplorerSection()),
              SizedBox(width: AppSpacing.s16),
              Expanded(child: StartupExplorerSection()),
            ],
        ),
      ],
    );
  }
}
