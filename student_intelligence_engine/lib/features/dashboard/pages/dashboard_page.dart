import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/ui_components.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Build with context.', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 8),
          const Text('Validate your ideas, discover opportunities, and understand the research landscape.', style: TextStyle(color: AppColors.textSecondary, fontSize: 16)),
          const SizedBox(height: 48),
          
          const SectionHeader(title: 'Quick Actions'),
          const SizedBox(height: 24),
          AppCard(
            color: AppColors.textPrimary,
            onTap: () => context.push('/reality-check'),
            child: Row(
              children: [
                const Icon(LucideIcons.search, color: Colors.white, size: 32),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Reality Check', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                      const SizedBox(height: 4),
                      Text('Analyze your next idea against existing research and products', style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 15)),
                    ],
                  ),
                ),
                const Icon(LucideIcons.arrowRight, color: Colors.white),
              ],
            ),
          ),
          const SizedBox(height: 48),
          
          const SectionHeader(title: 'Recent Activity'),
          const SizedBox(height: 24),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _buildActivityRow(LucideIcons.checkCircle2, 'Validated "AI Voice Deepfake Detection"', '2 hours ago', AppColors.statusLow),
                _buildActivityRow(LucideIcons.bookmark, 'Saved Google Hackathon opportunity', '1 day ago', AppColors.accent),
                _buildActivityRow(LucideIcons.fileText, 'Read "Attention Is All You Need"', '2 days ago', AppColors.textSecondary),
              ],
            ),
          )
        ],
      ),
    );
  }



  Widget _buildActivityRow(IconData icon, String title, String time, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: iconColor),
          const SizedBox(width: 16),
          Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
          Text(time, style: const TextStyle(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
