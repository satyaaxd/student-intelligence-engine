import 'package:flutter/material.dart';

class UnknownsCard extends StatelessWidget {
  final List<String> unknowns;

  const UnknownsCard({
    super.key,
    required this.unknowns,
  });

  @override
  Widget build(BuildContext context) {
    return _BaseReportCard(
      title: 'What we still don’t know',
      icon: Icons.help_outline_rounded,
      child: Column(
        children: unknowns
            .map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('•'),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        item,
                        style:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  height: 1.5,
                                ),
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _BaseReportCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _BaseReportCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: Theme.of(context).colorScheme.primary,
              ),

              const SizedBox(width: 10),

              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          child,
        ],
      ),
    );
  }
}