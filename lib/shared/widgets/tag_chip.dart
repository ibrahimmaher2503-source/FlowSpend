import 'package:flutter/material.dart';
import '../../core/constants/app_text_styles.dart';

class TagChip extends StatelessWidget {
  final String label;
  final Color color;
  final Widget? icon;
  final VoidCallback? onTap;

  const TagChip({
    super.key,
    required this.label,
    required this.color,
    this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(100),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: color.withValues(alpha: 0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                icon!,
                const SizedBox(width: 4),
              ],
              Text(
                label,
                style: AppTextStyles.label.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
