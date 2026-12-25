import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/idea_model.dart';

class IdeaConfirmPage extends StatefulWidget {
  final String rawIdea;

  const IdeaConfirmPage({
    super.key,
    required this.rawIdea,
  });

  @override
  State<IdeaConfirmPage> createState() => _IdeaConfirmPageState();
}

class _IdeaConfirmPageState extends State<IdeaConfirmPage> {
  late final TextEditingController _titleController;
  late final TextEditingController _problemController;
  late final TextEditingController _usersController;

  late List<String> _technologies;
  late List<String> _features;

  @override
  void initState() {
    super.initState();

    final idea = widget.rawIdea;

    _titleController = TextEditingController(
      text: 'AI-Powered Voice Deepfake Detection',
    );

    _problemController = TextEditingController(
      text: idea,
    );

    _usersController = TextEditingController(
      text: 'Individuals, businesses, and call-center operators',
    );

    _technologies = [
      'Artificial Intelligence',
      'Audio Classification',
      'Deep Learning',
      'Real-Time Processing',
    ];

    _features = [
      'Real-time voice analysis',
      'Deepfake risk detection',
      'Risk indicator',
      'On-device processing',
    ];
  }

  @override
  void dispose() {
    _titleController.dispose();
    _problemController.dispose();
    _usersController.dispose();
    super.dispose();
  }

  void _confirm() {
    final idea = IdeaModel(
      rawIdea: widget.rawIdea,
      title: _titleController.text.trim(),
      problem: _problemController.text.trim(),
      targetUsers: _usersController.text.trim(),
      technologies: _technologies,
      keyFeatures: _features,
    );

    context.push(
      '/research',
      extra: idea,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Text('Review Your Idea'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 900,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),

                  const SizedBox(height: 32),

                  _buildTextField(
                    context,
                    label: 'Working title',
                    controller: _titleController,
                  ),

                  const SizedBox(height: 20),

                  _buildTextField(
                    context,
                    label: 'Problem / idea',
                    controller: _problemController,
                    maxLines: 5,
                  ),

                  const SizedBox(height: 20),

                  _buildTextField(
                    context,
                    label: 'Target users',
                    controller: _usersController,
                  ),

                  const SizedBox(height: 28),

                  _buildChipSection(
                    context,
                    title: 'Technologies',
                    items: _technologies,
                    icon: Icons.memory_rounded,
                  ),

                  const SizedBox(height: 24),

                  _buildChipSection(
                    context,
                    title: 'Key features',
                    items: _features,
                    icon: Icons.auto_awesome_rounded,
                  ),

                  const SizedBox(height: 36),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => context.pop(),
                          child: const Text('Edit Idea'),
                        ),
                      ),

                      const SizedBox(width: 16),

                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _confirm,
                          icon: const Icon(
                            Icons.arrow_forward_rounded,
                          ),
                          label: const Text('Confirm & Research'),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'IDEA AS UNDERSTOOD',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
              ),
        ),

        const SizedBox(height: 12),

        Text(
          'Before we search, let’s make sure we understood you.',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),

        const SizedBox(height: 12),

        Text(
          'Review the interpretation below. You can change anything '
          'that does not accurately represent your idea.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.black54,
                height: 1.5,
              ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    BuildContext context, {
    required String label,
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: const InputDecoration(),
        ),
      ],
    );
  }

  Widget _buildChipSection(
    BuildContext context, {
    required String title,
    required List<String> items,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: Theme.of(context).colorScheme.primary,
            ),

            const SizedBox(width: 8),

            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: items
              .map(
                (item) => Chip(
                  label: Text(item),
                  deleteIcon: const Icon(
                    Icons.close,
                    size: 16,
                  ),
                  onDeleted: () {
                    setState(() {
                      items.remove(item);
                    });
                  },
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}