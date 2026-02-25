import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/app_card.dart';
import '../providers/monthly_insights_provider.dart';
import 'insight_card.dart';

/// Monthly Insights feed widget with insights list
///
/// Features (T084-T087):
/// - Scrollable vertical list of insight cards (T084)
/// - Empty state for insufficient data (T085)
/// - Pull-to-refresh gesture (T086)
/// - Offline indicator (T087)
class MonthlyInsightsFeed extends ConsumerWidget {
  const MonthlyInsightsFeed({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final insightsAsync = ref.watch(monthlyInsightsProvider);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with refresh button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.monthlyInsightsTitle,
                style: AppTextStyles.h3,
              ),
              IconButton(
                onPressed: () {
                  ref.invalidate(monthlyInsightsProvider);
                },
                icon: const Icon(Icons.refresh, color: AppColors.primary),
                tooltip: AppStrings.refreshInsights,
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),

          // Insights list or state
          insightsAsync.when(
            data: (insights) {
              if (insights.isEmpty) {
                // T085: Empty state
                return _buildEmptyState();
              }

              // T084: Scrollable list of insights
              return Column(
                children: [
                  // T087: Offline indicator (if needed)
                  // TODO: Add connectivity check
                  // if (!isOnline)
                  //   _buildOfflineIndicator(),

                  // Insights list
                  ...insights.map((insight) {
                    final isStale = _isStaleInsight(insight.generatedAt);
                    return InsightCard(
                      insight: insight,
                      isStale: isStale,
                    );
                  }),
                ],
              );
            },
            loading: () => _buildLoadingState(),
            error: (error, stack) => _buildErrorState(),
          ),
        ],
      ),
    );
  }

  // ─── Empty State (T085) ───────────────────────────────────────────────

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        children: [
          const Icon(
            Icons.lightbulb_outline,
            size: 64,
            color: AppColors.textMuted,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            AppStrings.noEnoughDataForInsights,
            style: AppTextStyles.h3.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            AppStrings.recordExpensesPrompt,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textMuted,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ─── Loading State ────────────────────────────────────────────────────

  Widget _buildLoadingState() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      alignment: Alignment.center,
      child: const CircularProgressIndicator(),
    );
  }

  // ─── Error State ──────────────────────────────────────────────────────

  Widget _buildErrorState() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: AppColors.danger,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            AppStrings.insightsError,
            style: AppTextStyles.bodyLarge.copyWith(
              color: AppColors.danger,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            AppStrings.refreshPage,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textMuted,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ─── Offline Indicator (T087) ─────────────────────────────────────────

  Widget _buildOfflineIndicator() {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.accent.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.cloud_off,
            size: 20,
            color: AppColors.accent,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              AppStrings.offlineResultsFromCache,
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.accent,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────

  bool _isStaleInsight(DateTime generatedAt) {
    final now = DateTime.now();
    return generatedAt.month != now.month || generatedAt.year != now.year;
  }
}
