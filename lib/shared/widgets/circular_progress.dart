import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class CircularProgress extends StatelessWidget {
  final double value; // 0.0 to 1.0
  final double size;
  final double strokeWidth;
  final Widget? child;
  final Color? color;

  const CircularProgress({
    super.key,
    required this.value,
    this.size = 60.0,
    this.strokeWidth = 6.0,
    this.child,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final progressColor = color ?? AppColors.primary;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: 1.0, // Background full circle
            strokeWidth: strokeWidth,
            color: AppColors.surfaceElevated,
          ),
          CircularProgressIndicator(
            value: value.clamp(0.0, 1.0),
            strokeWidth: strokeWidth,
            color: progressColor,
            strokeCap: StrokeCap.round,
            backgroundColor: Colors.transparent,
          ),
          if (child != null) Center(child: child!),
        ],
      ),
    );
  }
}
