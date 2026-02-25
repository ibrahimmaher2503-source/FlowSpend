import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../providers/financial_health_provider.dart';
import '../widgets/can_afford_card.dart';
import '../widgets/financial_health_score_card.dart';
import '../widgets/monthly_insights_feed.dart';
import '../widgets/receipt_judge_card.dart';

/// AI Insights Screen - Main entry point for AI-powered financial analysis
///
/// User Story 1: Financial Health Score ✓
/// User Story 2: Can I Afford It Analysis ✓
/// User Story 3: Receipt Judge Commentary ✓
/// User Story 4: Monthly Insights Feed ✓
class AiInsightsScreen extends ConsumerWidget {
  const AiInsightsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scoreAsync = ref.watch(financialHealthScoreProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          AppStrings.aiInsightsTitle,
          style: AppTextStyles.h2,
        ),
        centerTitle: false,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // Invalidate cache and recalculate
          ref.invalidate(financialHealthScoreProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            // T035: Financial Health Score Card (User Story 1)
            scoreAsync.when(
              data: (score) {
                if (score == null) {
                  return _buildNoDataState();
                }
                return FinancialHealthScoreCard(
                  score: score,
                  onDetailsTap: () {
                    // TODO: Navigate to detailed breakdown screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('التفاصيل الكاملة قريباً 🎯'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                );
              },
              loading: () => _buildLoadingState(),
              error: (error, stack) => _buildErrorState(),
            ),

            const SizedBox(height: AppSpacing.lg),

            // T051: Can Afford Card (User Story 2)
            const CanAffordCard(),

            const SizedBox(height: AppSpacing.lg),

            // T070: Receipt Judge Card (User Story 3)
            const ReceiptJudgeCard(),

            const SizedBox(height: AppSpacing.lg),

            // T088: Monthly Insights Feed (User Story 4)
            const MonthlyInsightsFeed(),
          ],
        ),
      ),
    );
  }

  // ─── State Widgets ─────────────────────────────────────────────────────

  Widget _buildLoadingState() {
    return Container(
      height: 400,
      alignment: Alignment.center,
      child: const CircularProgressIndicator(),
    );
  }

  Widget _buildNoDataState() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.analytics_outlined,
            size: 64,
            color: AppColors.textMuted,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'لا توجد بيانات كافية',
            style: AppTextStyles.h3.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'سجل معاملاتك لمدة أسبوع على الأقل لحساب مؤشر صحتك المالية',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textMuted,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.danger.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.danger.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: AppColors.danger,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'حدث خطأ',
            style: AppTextStyles.h3.copyWith(
              color: AppColors.danger,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'جرب تحديث الصفحة',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
