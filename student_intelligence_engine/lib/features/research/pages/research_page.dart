import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/ui_components.dart';
import '../../../core/models/models.dart';
import '../../../core/repositories/repositories.dart';

final researchRepoProvider = Provider<ResearchRepository>((ref) => MockResearchRepository());
final researchPapersProvider = FutureProvider<List<ResearchPaper>>((ref) async {
  return ref.read(researchRepoProvider).getResearchPapers();
});

class ResearchPage extends ConsumerWidget {
  const ResearchPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final papersAsync = ref.watch(researchPapersProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(32),
          child: SectionHeader(
            title: 'Research Intelligence',
            subtitle: 'Discover papers, gaps, and emerging topics.',
          ),
        ),
        const Divider(),
        Expanded(
          child: papersAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, st) => EmptyState(message: 'Error: $e'),
            data: (papers) {
              return ListView(
                padding: const EdgeInsets.all(32),
                children: [
                  const SectionHeader(title: 'Recommended Papers'),
                  const SizedBox(height: 24),
                  ...papers.map((p) => _buildPaperCard(context, p)),
                  const SizedBox(height: 48),
                  const SectionHeader(title: 'Research Gaps'),
                  const SizedBox(height: 24),
                  _buildGapCard(context),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPaperCard(BuildContext context, ResearchPaper paper) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(paper.domain, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
              Text(paper.relevance, style: const TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 12),
          Text(paper.title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text('${paper.authors} • ${paper.year}', style: const TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              border: Border(left: BorderSide(color: AppColors.border, width: 2)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(LucideIcons.lightbulb, size: 16, color: AppColors.textSecondary),
                const SizedBox(width: 12),
                Expanded(child: Text(paper.keyInsight, style: const TextStyle(fontStyle: FontStyle.italic))),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Divider(),
        ],
      ),
    );
  }

  Widget _buildGapCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(LucideIcons.target, color: AppColors.statusHigh),
              const SizedBox(width: 12),
              Text('Identified Gap', style: Theme.of(context).textTheme.titleLarge),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Low-latency deepfake detection on edge devices without cloud dependency.'),
          const SizedBox(height: 24),
          AppButton(text: 'Explore this gap', onPressed: () {}, isPrimary: false),
        ],
      ),
    );
  }
}
