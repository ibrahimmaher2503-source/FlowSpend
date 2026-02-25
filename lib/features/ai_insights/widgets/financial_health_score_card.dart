import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/app_card.dart';
import '../models/financial_health_score.dart';
import 'score_arc_painter.dart';
import 'sub_metric_row.dart';

/// Main card widget displaying the Financial Health Score
///
/// Features (T028-T033):
/// - Animated circular arc showing overall score (T029)
/// - Color-coded arc based on score value (T030)
/// - Arabic rating label (T031)
/// - Relative timestamp "آخر تحديث" (T032)
/// - Incomplete score indicator for <7 days data (T033)
class FinancialHealthScoreCard extends StatefulWidget {
  final FinancialHealthScore score;
  final VoidCallback? onDetailsTap;

  const FinancialHealthScoreCard({
    super.key,
    required this.score,
    this.onDetailsTap,
  });

  @override
  State<FinancialHealthScoreCard> createState() =>
      _FinancialHealthScoreCardState();
}

class _FinancialHealthScoreCardState extends State<FinancialHealthScoreCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // T029: Arc animation with 1-second duration
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    );

    // Start animation on mount
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Title + Details button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.financialHealthScore,
                style: AppTextStyles.h3,
              ),
              if (widget.onDetailsTap != null)
                TextButton(
                  onPressed: widget.onDetailsTap,
                  child: Text(
                    AppStrings.scoreDetails,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),

          // T033: Incomplete score indicator (if < 7 days of data)
          if (widget.score.isIncomplete) ...[
            _buildIncompleteIndicator(),
            const SizedBox(height: AppSpacing.lg),
          ],

          // Score arc visualization
          Center(
            child: SizedBox(
              width: 200,
              height: 200,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Animated arc (T029, T030)
                  AnimatedBuilder(
                    animation: _animation,
                    builder: (context, child) {
                      return CustomPaint(
                        size: const Size(200, 200),
                        painter: ScoreArcPainter(
                          score: widget.score.score,
                          animationValue: _animation.value,
                          strokeWidth: 12.0,
                        ),
                      );
                    },
                  ),

                  // Score number and rating label (T031)
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${widget.score.score}',
                        style: AppTextStyles.display.copyWith(
                          fontSize: 48,
                          color: _getScoreColor(),
                        ),
                      ),
                      Text(
                        widget.score.ratingLabel,
                        style: AppTextStyles.h3.copyWith(
                          color: AppColors.textSecondary,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // T032: Last updated timestamp
          Center(
            child: Text(
              '${AppStrings.lastUpdated}: ${_getRelativeTimestamp(widget.score.lastCalculatedAt)}',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textMuted,
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.xl),

          // Sub-metrics breakdown
          SubMetricRow(
            icon: Icons.account_balance_wallet,
            label: AppStrings.budgetAdherence,
            value: widget.score.budgetAdherence,
            maxValue: 30,
            color: AppColors.primary,
          ),
          SubMetricRow(
            icon: Icons.savings,
            label: AppStrings.savingsRate,
            value: widget.score.savingsRate,
            maxValue: 30,
            color: AppColors.secondary,
          ),
          SubMetricRow(
            icon: Icons.local_fire_department,
            label: AppStrings.dailyStreak,
            value: widget.score.streakScore,
            maxValue: 20,
            color: AppColors.accent,
          ),
          SubMetricRow(
            icon: Icons.flag,
            label: AppStrings.goalProgress,
            value: widget.score.goalProgress,
            maxValue: 20,
            color: AppColors.success,
          ),
        ],
      ),
    );
  }

  // ─── Helper Methods ────────────────────────────────────────────────────

  /// T030: Color coding based on score value
  Color _getScoreColor() {
    if (widget.score.score < 40) return AppColors.danger; // Red
    if (widget.score.score < 70) return AppColors.accent; // Amber
    return AppColors.success; // Green
  }

  /// T032: Relative timestamp in Arabic
  /// Examples: "الآن", "منذ دقيقتين", "منذ 3 ساعات", "منذ يومين"
  String _getRelativeTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inSeconds < 60) {
      return 'الآن';
    } else if (difference.inMinutes < 60) {
      final minutes = difference.inMinutes;
      if (minutes == 1) return 'منذ دقيقة';
      if (minutes == 2) return 'منذ دقيقتين';
      return 'منذ $minutes دقائق';
    } else if (difference.inHours < 24) {
      final hours = difference.inHours;
      if (hours == 1) return 'منذ ساعة';
      if (hours == 2) return 'منذ ساعتين';
      return 'منذ $hours ساعات';
    } else {
      final days = difference.inDays;
      if (days == 1) return 'منذ يوم';
      if (days == 2) return 'منذ يومين';
      return 'منذ $days أيام';
    }
  }

  /// T033: Incomplete score indicator for users with <7 days transaction history
  Widget _buildIncompleteIndicator() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(
          color: AppColors.accent.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.info_outline,
            color: AppColors.accent,
            size: 20,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              'نحتاج بيانات أكثر — سجل معاملاتك لمدة أسبوع',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.accent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
