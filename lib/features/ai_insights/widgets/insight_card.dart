import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../models/monthly_insight.dart';

/// Individual insight card widget
///
/// Features (T083):
/// - Icon with accent color background
/// - Title and description
/// - Calculated impact (if available)
/// - Color coding: yellow for savings, purple for positive patterns
/// - Stale indicator (T082) - faded opacity with month tag
class InsightCard extends StatelessWidget {
  final MonthlyInsight insight;
  final bool isStale; // True if from previous month

  const InsightCard({
    super.key,
    required this.insight,
    this.isStale = false,
  });

  @override
  Widget build(BuildContext context) {
    // Get color (override or default from type)
    final accentColor = insight.accentColor != null
        ? Color(int.parse(insight.accentColor!.substring(1), radix: 16) + 0xFF000000)
        : insight.insightType.color;

    // Get icon (override or default from type)
    final iconData = insight.icon != null
        ? IconData(
            int.parse(insight.icon!),
            fontFamily: 'MaterialIcons',
          )
        : insight.insightType.icon;

    return Opacity(
      opacity: isStale ? 0.5 : 1.0, // T082: Fade if stale
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: accentColor.withValues(alpha: 0.3),
            width: 2,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon container
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                iconData,
                color: accentColor,
                size: 24,
              ),
            ),

            const SizedBox(width: AppSpacing.md),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title with stale indicator
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          insight.title,
                          style: AppTextStyles.bodyLarge.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (isStale) // T082: Show month tag if stale
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: AppSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.textMuted.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Text(
                            _getMonthTag(insight.generatedAt),
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textMuted,
                              fontSize: 10,
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  // Description
                  Text(
                    insight.description,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                      height: 1.5,
                    ),
                  ),

                  // Calculated impact (if available)
                  if (insight.calculatedImpact != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: accentColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.trending_up,
                            size: 16,
                            color: accentColor,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            _formatImpact(insight.calculatedImpact!),
                            style: AppTextStyles.bodySmall.copyWith(
                              color: accentColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────

  String _formatImpact(double impact) {
    // If < 100, assume percentage; otherwise, assume EGP amount
    if (impact < 100) {
      return '${impact.toStringAsFixed(0)}% ${AppStrings.improvement}';
    } else {
      return '${impact.toStringAsFixed(0)} ${AppStrings.egp} ${AppStrings.savings}';
    }
  }

  String _getMonthTag(DateTime date) {
    final monthName = AppStrings.getMonthName(date.month);
    return AppStrings.fromMonth.replaceAll('{month}', monthName);
  }
}
