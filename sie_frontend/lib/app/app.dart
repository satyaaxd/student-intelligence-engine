import 'package:flutter/material.dart';
import 'router.dart';
import '../core/theme/app_theme.dart';

class StudentIntelligenceApp extends StatelessWidget {
  const StudentIntelligenceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'SIE',
      theme: AppTheme.dark(),
      routerConfig: appRouter,
    );
  }
}