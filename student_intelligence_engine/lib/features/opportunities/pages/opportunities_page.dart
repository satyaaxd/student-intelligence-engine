import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/ui_components.dart';
import '../../../core/models/models.dart';
import '../providers/opportunity_provider.dart';

class OpportunitiesPage extends ConsumerWidget {
  final String title;
  final String typeFilter; // '' for all

  const OpportunitiesPage({
    super.key,
    required this.title,
    this.typeFilter = '',
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final opportunitiesAsync = ref.watch(opportunitiesProvider(typeFilter));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(32),
          child: SectionHeader(
            title: title,
            subtitle: 'Find what is worth your attention.',
          ),
        ),
        const Divider(),
        Expanded(
          child: opportunitiesAsync.when(
            loading: () => ListView.builder(
              padding: const EdgeInsets.all(32),
              itemCount: 3,
              itemBuilder: (context, index) => const Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: SkeletonCard(height: 150),
              ),
            ),
            error: (e, st) => EmptyState(message: 'Error: $e'),
            data: (opportunities) {
              if (opportunities.isEmpty) {
                return const EmptyState(message: 'No opportunities found.', icon: LucideIcons.searchX);
              }
              
              return ListView.builder(
                padding: const EdgeInsets.all(32),
                itemCount: opportunities.length,
                itemBuilder: (context, index) {
                  return _OpportunityCard(opportunity: opportunities[index]);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _OpportunityCard extends StatelessWidget {
  final Opportunity opportunity;

  const _OpportunityCard({required this.opportunity});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(opportunity.title, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Text(opportunity.organization, style: const TextStyle(fontSize: 16, color: AppColors.textSecondary)),
                  ],
                ),
              ),
              StatusBadge(status: '${opportunity.matchScore}% Match'),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(LucideIcons.mapPin, size: 16, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text(opportunity.location, style: const TextStyle(color: AppColors.textSecondary, fontSize: 14)),
              const SizedBox(width: 16),
              Icon(LucideIcons.calendar, size: 16, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text(opportunity.deadline, style: const TextStyle(color: AppColors.textSecondary, fontSize: 14)),
              const SizedBox(width: 16),
              Icon(LucideIcons.tag, size: 16, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text(opportunity.type, style: const TextStyle(color: AppColors.textSecondary, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: opportunity.skills.map((skill) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Text(skill, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            )).toList(),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              border: Border(left: BorderSide(color: AppColors.border, width: 2)),
            ),
            child: Row(
              children: [
                const Icon(LucideIcons.sparkles, size: 16, color: AppColors.accent),
                const SizedBox(width: 8),
                Expanded(child: Text(opportunity.whyMatches, style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic))),
                const SizedBox(width: 16),
                AppButton(
                  text: 'View',
                  isPrimary: false,
                  onPressed: () => context.push('/opportunities/${opportunity.id}'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Divider(),
        ],
      ),
    );
  }
}
