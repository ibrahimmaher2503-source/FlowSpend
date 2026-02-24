import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';

class AppProgressBar extends StatelessWidget {
  final double value; // 0.0 to 1.0+
  final double height;
  final bool showLabel;
  final double warningAt;

  const AppProgressBar({
    super.key,
    required this.value,
    this.height = 8.0,
    this.showLabel = false,
    this.warningAt = 0.8,
  });

  @override
  Widget build(BuildContext context) {
    Color getProgressColor() {
      if (value < warningAt * 0.75) {
        return AppColors.success;
      } else if (value < warningAt) {
        return AppColors.accent;
      } else {
        return AppColors.danger;
      }
    }

    final isOverLimit = value > 1.0;
    final displayValue = value.clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showLabel || isOverLimit)
          Padding(
            padding: const EdgeInsets.only(bottom: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (showLabel)
                  Text(
                    '${(value * 100).toInt()}%',
                    style: AppTextStyles.label,
                  ),
                if (isOverLimit)
                  Text(
                    AppStrings.exceededLimit,
                    style:
                        AppTextStyles.label.copyWith(color: AppColors.danger),
                  )
                else
                  const SizedBox.shrink(),
              ],
            ),
          ),
        Container(
          height: height,
          decoration: BoxDecoration(
            color: AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(height / 2),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerRight, // RTL fill
            widthFactor: displayValue,
            child: Container(
              decoration: BoxDecoration(
                color: getProgressColor(),
                borderRadius: BorderRadius.circular(height / 2),
                boxShadow: [
                  BoxShadow(
                    color: getProgressColor().withValues(alpha: 0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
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
