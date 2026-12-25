import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import 'widgets/discover_filters.dart';
import 'widgets/discover_search.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 800;
        final horizontalPadding = isDesktop ? 64.0 : 24.0;

        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            horizontalPadding,
            isDesktop ? 64 : 40,
            horizontalPadding,
            80,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Discover',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  letterSpacing: -1.0,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Find opportunities that match your profile and goals.',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 48),
              const DiscoverSearch(),
              const SizedBox(height: 24),
              const DiscoverFilters(),
              const SizedBox(height: 48),
              const Text(
                'RECOMMENDED OPPORTUNITIES',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: AppColors.textMuted,
                ),
              ),
              const SizedBox(height: 24),
              const Divider(),
              _buildListItem(
                type: 'Internship',
                title: 'Flutter Developer Intern',
                organisation: 'Tech Startup',
                location: 'Remote',
                match: '92%',
                skills: ['Flutter', 'Dart', 'Firebase'],
              ),
              const Divider(),
              _buildListItem(
                type: 'Hackathon',
                title: 'AI Innovation Challenge',
                organisation: 'Innovation Lab',
                location: 'Chennai',
                match: '88%',
                skills: ['Python', 'AI', 'Machine Learning'],
              ),
              const Divider(),
              _buildListItem(
                type: 'Research',
                title: 'Deep Learning Research Program',
                organisation: 'Research Laboratory',
                location: 'Bangalore',
                match: '81%',
                skills: ['Python', 'Deep Learning', 'Research'],
              ),
              const Divider(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildListItem({
    required String type,
    required String title,
    required String organisation,
    required String location,
    required String match,
    required List<String> skills,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      match,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.success,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      type.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$organisation  ·  $location',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: skills.map((s) {
                    return Text(
                      s,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textMuted,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(width: 24),
          const Icon(
            Icons.arrow_forward,
            color: AppColors.textMuted,
            size: 20,
          ),
        ],
      ),
    );
  }
}