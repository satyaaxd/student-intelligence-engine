import 'package:flutter/material.dart';

import '../models/reality_report_model.dart';

class OverlapCard extends StatelessWidget {
  final OverlapItem item;

  const OverlapCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final color = item.severity == 'High'
        ? Colors.red
        : Colors.orange;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.06),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 10,
            height: 10,
            margin: const EdgeInsets.only(top: 6),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                      ),
                    ),

                    Text(
                      item.severity,
                      style:
                          Theme.of(context).textTheme.labelMedium?.copyWith(
                                color: color,
                                fontWeight: FontWeight.w800,
                              ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Text(
                  item.description,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.black54,
                        height: 1.5,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}