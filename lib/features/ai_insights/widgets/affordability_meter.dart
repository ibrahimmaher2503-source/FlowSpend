import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';

/// Affordability meter widget with animated progress bar
///
/// Color coding (T044):
/// - Red (<40): Cannot afford
/// - Amber (40-69): Risky
/// - Green (70-100): Can afford
class AffordabilityMeter extends StatefulWidget {
  final int score;
  final bool animate;

  const AffordabilityMeter({
    super.key,
    required this.score,
    this.animate = true,
  });

  @override
  State<AffordabilityMeter> createState() => _AffordabilityMeterState();
}

class _AffordabilityMeterState extends State<AffordabilityMeter>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    if (widget.animate) {
      _controller.forward();
    } else {
      _controller.value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = widget.score / 100.0;
    final color = _getScoreColor();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Score number
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'مؤشر القدرة الشرائية',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            Text(
              '${widget.score}%',
              style: AppTextStyles.h3.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.sm),

        // Animated progress bar
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: LinearProgressIndicator(
                value: progress * _animation.value,
                backgroundColor: AppColors.divider,
                valueColor: AlwaysStoppedAnimation<Color>(color),
                minHeight: 12,
              ),
            );
          },
        ),

        const SizedBox(height: AppSpacing.xs),

        // Status label
        Text(
          _getStatusLabel(),
          style: AppTextStyles.bodySmall.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Color _getScoreColor() {
    if (widget.score >= 70) return AppColors.success; // Green
    if (widget.score >= 40) return AppColors.accent; // Amber
    return AppColors.danger; // Red
  }

  String _getStatusLabel() {
    if (widget.score >= 70) return '✓ قدرتك الشرائية ممتازة';
    if (widget.score >= 40) return '⚠ قدرتك الشرائية متوسطة';
    return '✗ قدرتك الشرائية ضعيفة';
  }
}
