import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class DiscoverFilters extends StatefulWidget {
  const DiscoverFilters({super.key});

  @override
  State<DiscoverFilters> createState() => _DiscoverFiltersState();
}

class _DiscoverFiltersState extends State<DiscoverFilters> {
  int selectedIndex = 0;

  final filters = const [
    'All',
    'Internships',
    'Hackathons',
    'Jobs',
    'Research',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          filters.length,
          (index) {
            final selected = selectedIndex == index;

            return Padding(
              padding: EdgeInsets.only(
                right: index == filters.length - 1 ? 0 : 10,
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? AppColors.primary
                        : AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selected
                          ? AppColors.primary
                          : AppColors.border,
                    ),
                  ),
                  child: Text(
                    filters[index],
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: selected
                          ? Colors.white
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}