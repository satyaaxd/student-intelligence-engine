import 'package:flutter/material.dart';
import 'router.dart';
import 'theme.dart';

class SieApp extends StatelessWidget {
  const SieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Student Intelligence Engine',
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}