import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radius.dart';

class AppLinearProgress extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final Color? color;
  final Color? backgroundColor;
  final double height;

  const AppLinearProgress({
    super.key,
    required this.progress,
    this.color,
    this.backgroundColor,
    this.height = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = color ?? AppColors.primary;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = backgroundColor ?? (isDark ? AppColors.darkSurfaceTint : AppColors.lightSurfaceTint);

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppRadius.r4),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: constraints.maxWidth * progress.clamp(0.0, 1.0),
              decoration: BoxDecoration(
                color: activeColor,
                borderRadius: BorderRadius.circular(AppRadius.r4),
              ),
            ),
          );
        },
      ),
    );
  }
}

class AppCircularProgress extends StatelessWidget {
  final double progress;
  final double size;
  final Color? color;
  final Color? backgroundColor;
  final double strokeWidth;
  final Widget? centerChild;

  const AppCircularProgress({
    super.key,
    required this.progress,
    this.size = 60.0,
    this.color,
    this.backgroundColor,
    this.strokeWidth = 6.0,
    this.centerChild,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = color ?? AppColors.primary;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = backgroundColor ?? (isDark ? AppColors.darkSurfaceTint : AppColors.lightSurfaceTint);

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            backgroundColor: bgColor,
            color: activeColor,
            strokeWidth: strokeWidth,
            strokeCap: StrokeCap.round,
          ),
          if (centerChild != null)
            Center(child: centerChild),
        ],
      ),
    );
  }
}
