import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class OpportunityCategoryRow extends StatelessWidget {
  const OpportunityCategoryRow({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            _buildTile(context, 'Internships', Icons.work, AppColors.primary, constraints),
            _buildTile(context, 'Jobs', Icons.business_center, AppColors.warning, constraints),
            _buildTile(context, 'Hackathons', Icons.code, AppColors.secondary, constraints),
            _buildTile(context, 'Research', Icons.science, AppColors.info, constraints),
            _buildTile(context, 'Startups', Icons.rocket, AppColors.error, constraints),
          ],
        );
      },
    );
  }

  Widget _buildTile(BuildContext context, String title, IconData icon, Color accent, BoxConstraints constraints) {
    // Calculate width to fit 5 items on desktop, 3 on tablet, 2 on mobile
    double width = constraints.maxWidth;
    if (width > 1200) {
      width = (width - (16 * 4)) / 5;
    } else if (width > 800) {
      width = (width - (16 * 2)) / 3;
    } else {
      width = (width - 16) / 2;
    }

    return Container(
      width: width,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: accent, size: 20),
              ),
              const Icon(Icons.arrow_outward, color: AppColors.textMuted, size: 16),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
