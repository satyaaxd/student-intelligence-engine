import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/ui_components.dart';
import '../providers/opportunity_provider.dart';

class OpportunityDetailPage extends ConsumerWidget {
  final String id;

  const OpportunityDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final opportunityAsync = ref.watch(opportunityDetailProvider(id));

    return opportunityAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => EmptyState(message: 'Error: $e'),
      data: (opportunity) {
        if (opportunity == null) {
          return const EmptyState(message: 'Opportunity not found');
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: const Row(
                      children: [
                        Icon(LucideIcons.arrowLeft, size: 16, color: AppColors.textSecondary),
                        SizedBox(width: 8),
                        Text('Back', style: TextStyle(color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(opportunity.title, style: Theme.of(context).textTheme.displaySmall),
                            const SizedBox(height: 8),
                            Text(opportunity.organization, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.textSecondary)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.statusLow.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('${opportunity.matchScore}% Match', style: const TextStyle(color: AppColors.statusLow, fontWeight: FontWeight.bold, fontSize: 16)),
                      )
                    ],
                  ),
                  const SizedBox(height: 32),
                  AppCard(
                    color: AppColors.background,
                    child: Row(
                      children: [
                        const Icon(LucideIcons.sparkles, color: AppColors.accent, size: 24),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Why this matches you', style: TextStyle(fontWeight: FontWeight.bold)),
                              const SizedBox(height: 4),
                              Text(opportunity.whyMatches, style: const TextStyle(color: AppColors.textSecondary)),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 48),
                  const SectionHeader(title: 'Description'),
                  const SizedBox(height: 16),
                  Text(opportunity.description, style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6)),
                  const SizedBox(height: 48),
                  const SectionHeader(title: 'Details'),
                  const SizedBox(height: 24),
                  _buildDetailRow(LucideIcons.mapPin, 'Location', opportunity.location),
                  _buildDetailRow(LucideIcons.calendar, 'Deadline', opportunity.deadline),
                  _buildDetailRow(LucideIcons.tag, 'Type', opportunity.type),
                  const SizedBox(height: 48),
                  const SectionHeader(title: 'Skills Required'),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: opportunity.skills.map((skill) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Text(skill, style: const TextStyle(fontSize: 14)),
                    )).toList(),
                  ),
                  const SizedBox(height: 64),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          text: 'Apply / Visit Source',
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 64),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: 16),
          SizedBox(width: 100, child: Text(label, style: const TextStyle(color: AppColors.textSecondary))),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
