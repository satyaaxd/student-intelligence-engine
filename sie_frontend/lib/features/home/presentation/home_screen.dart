import 'package:flutter/material.dart';

import 'widgets/dashboard_hero.dart';
import 'widgets/opportunity_category_row.dart';
import 'widgets/profile_match.dart';
import 'widgets/top_opportunities.dart';
import 'widgets/focus_areas.dart';
import 'widgets/today_plan.dart';
import 'widgets/quick_actions.dart';
import 'widgets/profile_summary.dart';
import 'widgets/skill_gap_analysis.dart';
import 'widgets/research_explorer.dart';
import 'widgets/startup_explorer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 1000;

        
        // Consistent spacing
        const double sectionSpacing = 24.0;
        
        return SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const DashboardHero(),
              const SizedBox(height: sectionSpacing),
              const OpportunityCategoryRow(),
              const SizedBox(height: sectionSpacing),
              
              if (isDesktop) ...[
                // Desktop Grid Layout
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Expanded(child: ProfileMatch()),
                              const SizedBox(width: sectionSpacing),
                              const Expanded(child: FocusAreas()),
                            ],
                          ),
                          const SizedBox(height: sectionSpacing),
                          const TopOpportunities(),
                        ],
                      ),
                    ),
                    const SizedBox(width: sectionSpacing),
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          const TodayPlan(),
                          const SizedBox(height: sectionSpacing),
                          const QuickActions(),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: sectionSpacing),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(child: ProfileSummary()),
                    const SizedBox(width: sectionSpacing),
                    const Expanded(child: SkillGapAnalysis()),
                  ],
                ),
                const SizedBox(height: sectionSpacing),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(child: ResearchExplorer()),
                    const SizedBox(width: sectionSpacing),
                    const Expanded(child: StartupExplorer()),
                  ],
                ),
              ] else ...[
                // Mobile / Tablet Stacked Layout
                const ProfileMatch(),
                const SizedBox(height: sectionSpacing),
                const FocusAreas(),
                const SizedBox(height: sectionSpacing),
                const TopOpportunities(),
                const SizedBox(height: sectionSpacing),
                const TodayPlan(),
                const SizedBox(height: sectionSpacing),
                const QuickActions(),
                const SizedBox(height: sectionSpacing),
                const ProfileSummary(),
                const SizedBox(height: sectionSpacing),
                const SkillGapAnalysis(),
                const SizedBox(height: sectionSpacing),
                const ResearchExplorer(),
                const SizedBox(height: sectionSpacing),
                const StartupExplorer(),
              ],
            ],
          ),
        );
      },
    );
  }
}
