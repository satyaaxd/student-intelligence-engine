import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/ui_components.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Build with context.',
                  style: Theme.of(context).textTheme.displayLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Text(
                  'Discover what exists, understand where your idea fits,\nand find the next opportunity worth pursuing.',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.normal,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    AppButton(
                      text: 'Reality-check an idea',
                      onPressed: () => context.go('/reality-check'),
                    ),
                    const SizedBox(width: 16),
                    AppButton(
                      text: 'Explore opportunities',
                      isPrimary: false,
                      onPressed: () => context.go('/opportunities'),
                    ),
                  ],
                ),
                const SizedBox(height: 64),
                Row(
                  children: [
                    Expanded(child: _buildStatCard('12', 'Relevant opportunities')),
                    const SizedBox(width: 16),
                    Expanded(child: _buildStatCard('8', 'Research matches')),
                    const SizedBox(width: 16),
                    Expanded(child: _buildStatCard('3', 'Ideas validated')),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: AppColors.textSecondary), textAlign: TextAlign.center),
      ],
    );
  }
}
