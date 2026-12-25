import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';

class ResearchLoadingPage extends StatefulWidget {
  const ResearchLoadingPage({super.key});

  @override
  State<ResearchLoadingPage> createState() => _ResearchLoadingPageState();
}

class _ResearchLoadingPageState extends State<ResearchLoadingPage> {
  int _currentStep = 0;
  final List<String> _steps = [
    'Understanding the idea',
    'Building research queries',
    'Searching relevant sources',
    'Comparing existing solutions',
    'Preparing reality check',
  ];

  @override
  void initState() {
    super.initState();
    _startProgress();
  }

  void _startProgress() async {
    for (int i = 0; i < _steps.length; i++) {
      await Future.delayed(const Duration(milliseconds: 1200));
      if (mounted) setState(() => _currentStep = i);
    }
    await Future.delayed(const Duration(milliseconds: 1000));
    if (mounted) context.go('/reality-check/report');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Researching your idea', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 48),
              ...List.generate(_steps.length, (index) {
                final isActive = index == _currentStep;
                final isDone = index < _currentStep;
                
                return Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Row(
                    children: [
                      Text(
                        '0${index + 1}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: isActive ? AppColors.textPrimary : (isDone ? AppColors.textSecondary : AppColors.border),
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: Text(
                          _steps[index],
                          style: TextStyle(
                            fontSize: 16,
                            color: isActive ? AppColors.textPrimary : (isDone ? AppColors.textSecondary : AppColors.border),
                            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                          ),
                        ),
                      ),
                      if (isActive)
                        const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
                      if (isDone)
                        const Icon(Icons.check, size: 18, color: AppColors.statusLow),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}