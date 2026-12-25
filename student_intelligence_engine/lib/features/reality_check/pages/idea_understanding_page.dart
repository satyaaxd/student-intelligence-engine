import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/ui_components.dart';
import '../providers/reality_check_provider.dart';

class IdeaUnderstandingPage extends ConsumerWidget {
  const IdeaUnderstandingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final idea = ref.watch(currentIdeaProvider);
    
    if (idea == null) {
      return const EmptyState(message: 'No idea found. Please go back.');
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('STEP 01 / UNDERSTAND', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.textSecondary, letterSpacing: 1.5)),
              const SizedBox(height: 16),
              const SectionHeader(
                title: 'Make sure we understood the idea.',
              ),
              const SizedBox(height: 32),
              
              _EditableSection(title: 'WORKING TITLE', content: idea.title),
              _EditableSection(title: 'PROBLEM', content: idea.problem),
              _EditableSection(title: 'TARGET USERS', content: idea.targetUsers),
              _EditableSection(title: 'TECHNOLOGY SIGNALS', content: idea.technologies.join(', ')),
              _EditableSection(title: 'KEY FEATURES', content: idea.features.join(', ')),
              
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  AppButton(text: 'Back', onPressed: () => context.pop(), isPrimary: false),
                  const SizedBox(width: 16),
                  AppButton(text: 'Start research', onPressed: () => context.push('/reality-check/research')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditableSection extends StatelessWidget {
  final String title;
  final String content;

  const _EditableSection({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textSecondary, letterSpacing: 1)),
          const SizedBox(height: 8),
          TextFormField(
            initialValue: content,
            maxLines: null,
            style: const TextStyle(fontSize: 16),
            decoration: const InputDecoration(
              isDense: true,
              filled: false,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
          ),
          const SizedBox(height: 12),
          const Divider(),
        ],
      ),
    );
  }
}
