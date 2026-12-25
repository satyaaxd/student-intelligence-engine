import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/ui_components.dart';
import '../../../core/models/models.dart';
import '../../../core/repositories/repositories.dart';

final studentRepoProvider = Provider<StudentRepository>((ref) => MockStudentRepository());
final studentProvider = FutureProvider<Student>((ref) => ref.read(studentRepoProvider).getCurrentStudent());

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final studentAsync = ref.watch(studentProvider);

    return studentAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => EmptyState(message: 'Error: $e'),
      data: (student) => SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context, student),
                const SizedBox(height: 48),
                _buildSection(context, 'Skills', student.skills),
                const SizedBox(height: 32),
                _buildSection(context, 'Interests', student.interests),
                const SizedBox(height: 32),
                _buildSection(context, 'Career Goals', student.careerGoals),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, Student student) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircleAvatar(
          radius: 48,
          backgroundColor: AppColors.border,
          child: Icon(LucideIcons.user, size: 48, color: AppColors.textSecondary),
        ),
        const SizedBox(width: 32),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(student.name, style: Theme.of(context).textTheme.displaySmall),
              const SizedBox(height: 8),
              Text(student.degree, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.textSecondary)),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(LucideIcons.graduationCap, size: 16, color: AppColors.textSecondary),
                  const SizedBox(width: 8),
                  Text('${student.college} • ${student.year}', style: const TextStyle(color: AppColors.textSecondary)),
                ],
              ),
              const SizedBox(height: 24),
              AppButton(text: 'Edit Profile', onPressed: () {}, isPrimary: false),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildSection(BuildContext context, String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: title),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: items.map((item) => Chip(
            label: Text(item),
            backgroundColor: AppColors.surface,
            side: const BorderSide(color: AppColors.border),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          )).toList(),
        ),
      ],
    );
  }
}
