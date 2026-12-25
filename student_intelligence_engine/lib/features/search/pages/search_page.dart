import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/widgets/ui_components.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(32),
          child: TextField(
            autofocus: true,
            style: const TextStyle(fontSize: 24),
            decoration: const InputDecoration(
              hintText: 'Search opportunities, research, companies...',
              prefixIcon: Icon(LucideIcons.search, size: 24),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              filled: false,
            ),
          ),
        ),
        const Divider(),
        const Expanded(
          child: EmptyState(
            message: 'Type to start searching across the intelligence engine.',
            icon: LucideIcons.search,
          ),
        ),
      ],
    );
  }
}
