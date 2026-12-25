import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/ui_components.dart';
import '../../../core/data/mock/mock_data.dart';
import '../providers/reality_check_provider.dart';

class IdeaInputPage extends ConsumerStatefulWidget {
  const IdeaInputPage({super.key});

  @override
  ConsumerState<IdeaInputPage> createState() => _IdeaInputPageState();
}

class _IdeaInputPageState extends ConsumerState<IdeaInputPage> {
  final _controller = TextEditingController();

  void _submit() {
    if (_controller.text.trim().isEmpty) return;
    // Set mock data based on input for now
    ref.read(currentIdeaProvider.notifier).state = MockData.sampleIdea;
    context.push('/reality-check/confirm');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                title: 'Know before you build.',
                subtitle: "Describe what you're thinking of building.\nWe'll help you understand the landscape before you invest time building it.",
              ),
              const SizedBox(height: 48),
              TextField(
                controller: _controller,
                maxLines: 6,
                style: const TextStyle(fontSize: 18),
                decoration: const InputDecoration(
                  hintText: 'e.g. An AI system that detects deepfake voices during phone calls...',
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  AppButton(text: 'Check idea', onPressed: _submit),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}