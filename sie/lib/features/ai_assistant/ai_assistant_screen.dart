import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../shared/widgets/ui/app_card.dart';

class AiAssistantScreen extends StatefulWidget {
  const AiAssistantScreen({super.key});

  @override
  State<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends State<AiAssistantScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> _messages = [
    {
      'isUser': false,
      'text': 'Hi Sivarathinam 👋\nWhat are we working on today?',
    }
  ];

  final List<String> _suggestedPrompts = [
    'Find internships for me',
    'What skills should I learn?',
    'Find research papers for my interests',
    'Which startups should I explore?',
    'Analyze my career direction',
  ];

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add({
        'isUser': true,
        'text': text,
      });
      // Mock loading state
      _messages.add({
        'isUser': false,
        'text': '...',
        'isLoading': true,
      });
    });
    _controller.clear();

    // Mock response after delay
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _messages.removeLast();
          _messages.add({
            'isUser': false,
            'text': 'As a frontend-only mockup, I cannot process this request yet. But I am ready to be connected to the backend!',
          });
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.s24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('AI Assistant', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('Your personal student intelligence assistant.', style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
            ],
          ),
        ),
        
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s24).copyWith(bottom: AppSpacing.s24),
            child: AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  // Chat history
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.all(AppSpacing.s24),
                      itemCount: _messages.length,
                      separatorBuilder: (context, index) => const SizedBox(height: AppSpacing.s24),
                      itemBuilder: (context, index) {
                        final msg = _messages[index];
                        final isUser = msg['isUser'] as bool;
                        final isLoading = msg['isLoading'] == true;
                        
                        return Row(
                          mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (!isUser) ...[
                              CircleAvatar(
                                backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                                child: const Icon(Icons.auto_awesome, color: AppColors.primary, size: 20),
                              ),
                              const SizedBox(width: AppSpacing.s16),
                            ],
                            Flexible(
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s20, vertical: AppSpacing.s16),
                                decoration: BoxDecoration(
                                  color: isUser ? AppColors.primary : theme.colorScheme.onSurface.withValues(alpha: 0.05),
                                  borderRadius: BorderRadius.circular(16).copyWith(
                                    bottomRight: isUser ? const Radius.circular(4) : const Radius.circular(16),
                                    bottomLeft: !isUser ? const Radius.circular(4) : const Radius.circular(16),
                                  ),
                                ),
                                child: isLoading
                                  ? Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SizedBox(
                                          width: 16,
                                          height: 16,
                                          child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary),
                                        ),
                                      ],
                                    )
                                  : Text(
                                      msg['text'] as String,
                                      style: theme.textTheme.bodyLarge?.copyWith(
                                        color: isUser ? Colors.white : theme.colorScheme.onSurface,
                                        height: 1.5,
                                      ),
                                    ),
                              ),
                            ),
                            if (isUser) const SizedBox(width: 48), // Padding equivalent to avatar for alignment
                          ],
                        );
                      },
                    ),
                  ),
                  
                  // Input area
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.s24),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      border: Border(top: BorderSide(color: theme.dividerTheme.color ?? Colors.transparent)),
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Suggested Prompts
                        if (_messages.length == 1) ...[
                          Text('Suggested Prompts', style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.5), fontWeight: FontWeight.bold)),
                          const SizedBox(height: AppSpacing.s12),
                          Wrap(
                            spacing: AppSpacing.s8,
                            runSpacing: AppSpacing.s8,
                            children: _suggestedPrompts.map((prompt) => InkWell(
                              onTap: () {
                                _controller.text = prompt;
                              },
                              borderRadius: BorderRadius.circular(8),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: theme.dividerTheme.color ?? Colors.transparent),
                                ),
                                child: Text(prompt, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.8))),
                              ),
                            )).toList(),
                          ),
                          const SizedBox(height: AppSpacing.s20),
                        ],
                        
                        // Text Field
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _controller,
                                decoration: InputDecoration(
                                  hintText: 'Ask SIE anything...',
                                  filled: true,
                                  fillColor: theme.colorScheme.onSurface.withValues(alpha: 0.03),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(24),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                ),
                                onSubmitted: (_) => _sendMessage(),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.s16),
                            Container(
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                icon: const Icon(Icons.send, color: Colors.white),
                                onPressed: _sendMessage,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
