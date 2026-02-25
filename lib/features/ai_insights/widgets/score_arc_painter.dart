import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

/// Custom painter for the animated circular arc that visualizes financial health score
///
/// Features:
/// - Draws a circular arc from 0° to score% (0-100)
/// - Color gradient based on score value (red → amber → green)
/// - Supports animation via animationValue parameter
class ScoreArcPainter extends CustomPainter {
  final int score;
  final double animationValue; // 0.0 to 1.0
  final double strokeWidth;

  ScoreArcPainter({
    required this.score,
    required this.animationValue,
    this.strokeWidth = 12.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2 - strokeWidth / 2;

    // Background arc (full circle, dim color)
    final backgroundPaint = Paint()
      ..color = AppColors.divider
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Foreground arc (animated, color-coded by score)
    final foregroundPaint = Paint()
      ..shader = _getGradientShader(size, radius)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Calculate sweep angle based on score and animation
    // Full circle = 360° (2π radians)
    // Score range: 0-100 → Arc range: 0-270° (leave 90° gap at bottom)
    final maxSweepAngle = (270 * pi / 180); // 270° in radians
    final targetSweepAngle = (score / 100) * maxSweepAngle;
    final animatedSweepAngle = targetSweepAngle * animationValue;

    // Start angle: -135° (top-left, leaving 90° gap centered at bottom)
    final startAngle = -135 * pi / 180;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      animatedSweepAngle,
      false,
      foregroundPaint,
    );
  }

  /// Returns gradient shader based on score value
  /// - Red (<40): Poor financial health
  /// - Amber (40-69): Fair financial health
  /// - Green (70-100): Good to excellent financial health
  Shader _getGradientShader(Size size, double radius) {
    final center = Offset(size.width / 2, size.height / 2);

    Color startColor;
    Color endColor;

    if (score < 40) {
      // Poor: Red gradient
      startColor = AppColors.danger;
      endColor = AppColors.danger.withValues(alpha: 0.7);
    } else if (score < 70) {
      // Fair: Amber gradient
      startColor = AppColors.accent;
      endColor = AppColors.gold;
    } else {
      // Good/Excellent: Green gradient
      startColor = AppColors.secondary; // Teal
      endColor = AppColors.success; // Green
    }

    return SweepGradient(
      colors: [startColor, endColor],
      startAngle: -135 * pi / 180,
      endAngle: 135 * pi / 180,
    ).createShader(Rect.fromCircle(center: center, radius: radius));
  }

  @override
  bool shouldRepaint(covariant ScoreArcPainter oldDelegate) {
    return oldDelegate.score != score ||
        oldDelegate.animationValue != animationValue ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
