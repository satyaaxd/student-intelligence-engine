import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/ui_components.dart';
import '../../../core/models/models.dart';
import '../providers/reality_check_provider.dart';

class RealityReportPage extends ConsumerWidget {
  const RealityReportPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportAsync = ref.watch(realityReportProvider);

    return reportAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => EmptyState(message: 'Error: $e'),
      data: (report) => SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context, report),
                const SizedBox(height: 48),
                _buildSummary(context, report),
                const SizedBox(height: 48),
                _buildOverlap(context, report),
                const SizedBox(height: 48),
                _buildUnknowns(context, report),
                const SizedBox(height: 48),
                _buildDifferentiation(context, report),
                const SizedBox(height: 64),
                _buildNextAction(context, report),
                const SizedBox(height: 64),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, RealityReport report) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('REALITY CHECK', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.textSecondary, letterSpacing: 1.5)),
        const SizedBox(height: 16),
        Text('Your idea has overlap.\nNow let\'s understand where.', style: Theme.of(context).textTheme.displaySmall),
        const SizedBox(height: 24),
        StatusBadge(status: report.status),
      ],
    );
  }

  Widget _buildSummary(BuildContext context, RealityReport report) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('SUMMARY', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.textSecondary, letterSpacing: 1.5)),
        const SizedBox(height: 16),
        Text(report.summary, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.normal, height: 1.4)),
      ],
    );
  }

  Widget _buildOverlap(BuildContext context, RealityReport report) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Where your idea overlaps'),
        const SizedBox(height: 24),
        ...report.overlaps.map((overlap) => _buildOverlapCard(context, overlap)),
      ],
    );
  }

  Widget _buildOverlapCard(BuildContext context, OverlapCard overlap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: GlassSurface(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(overlap.title, style: Theme.of(context).textTheme.titleLarge)),
                StatusBadge(status: overlap.severity),
              ],
            ),
            const SizedBox(height: 12),
            Text(overlap.explanation, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary)),
            if (overlap.evidences.isNotEmpty) ...[
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 24),
              Text('EVIDENCE', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.textSecondary, letterSpacing: 1)),
              const SizedBox(height: 16),
              ...overlap.evidences.map((ev) => _buildEvidenceCard(context, ev)),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildEvidenceCard(BuildContext context, Evidence evidence) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border, width: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(evidence.type == 'Research Paper' ? LucideIcons.bookOpen : LucideIcons.globe, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(evidence.type, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                const SizedBox(height: 4),
                Text(evidence.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(evidence.source, style: const TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                    const SizedBox(width: 8),
                    const Text('•', style: TextStyle(color: AppColors.border)),
                    const SizedBox(width: 8),
                    Text(evidence.relevance, style: TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          const Icon(LucideIcons.externalLink, size: 16, color: AppColors.textSecondary),
        ],
      ),
    );
  }

  Widget _buildUnknowns(BuildContext context, RealityReport report) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'What we still don\'t know'),
        const SizedBox(height: 24),
        Column(
          children: report.unknowns.map((unknown) => 
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppColors.border, width: 0.5)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(LucideIcons.helpCircle, color: AppColors.textSecondary, size: 20),
                  const SizedBox(width: 16),
                  Expanded(child: Text(unknown, style: const TextStyle(fontSize: 16))),
                ],
              ),
            )
          ).toList(),
        ),
      ],
    );
  }

  Widget _buildDifferentiation(BuildContext context, RealityReport report) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Possible differentiation'),
        const SizedBox(height: 24),
        Column(
          children: report.differentiations.map((diff) => 
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppColors.border, width: 0.5)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(LucideIcons.lightbulb, color: AppColors.textSecondary, size: 20),
                  const SizedBox(width: 16),
                  Expanded(child: Text(diff, style: const TextStyle(fontSize: 16))),
                ],
              ),
            )
          ).toList(),
        ),
      ],
    );
  }

  Widget _buildNextAction(BuildContext context, RealityReport report) {
    return AppCard(
      color: AppColors.accent,
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('NEXT VALIDATION ACTION', style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
          const SizedBox(height: 16),
          Text(report.nextAction, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w500, height: 1.4)),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => context.go('/dashboard'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.accent,
              elevation: 0,
            ),
            child: const Text('Continue validation'),
          ),
        ],
      ),
    );
  }
}