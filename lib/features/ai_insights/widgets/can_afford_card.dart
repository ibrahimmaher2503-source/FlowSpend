import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/gradient_button.dart';
import '../models/can_afford_analysis.dart';
import '../providers/can_afford_provider.dart';
import 'affordability_meter.dart';

/// Can Afford card widget with input form and result display
///
/// Features (T045-T050):
/// - Input fields: item name + price (T045)
/// - Pulsing brain animation during loading (T046)
/// - Result display with meter, verdict, explanation (T047)
/// - Reset button (T048)
/// - Error handling with retry (T049)
/// - Offline indicator (T050)
class CanAffordCard extends ConsumerStatefulWidget {
  const CanAffordCard({super.key});

  @override
  ConsumerState<CanAffordCard> createState() => _CanAffordCardState();
}

class _CanAffordCardState extends ConsumerState<CanAffordCard>
    with SingleTickerProviderStateMixin {
  final _itemNameController = TextEditingController();
  final _priceController = TextEditingController();
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    // T046: Pulsing animation for loading state
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _itemNameController.dispose();
    _priceController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(canAffordProvider);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            AppStrings.canIAffordTitle,
            style: AppTextStyles.h3,
          ),

          const SizedBox(height: AppSpacing.lg),

          // T045-T050: Switch between input form and result display
          switch (state) {
            CanAffordInitial() => _buildInputForm(),
            CanAffordLoading() => _buildLoadingState(),
            CanAffordSuccess(:final analysis) =>
              _buildResultDisplay(analysis),
            CanAffordError(:final message) => _buildErrorState(message),
          },
        ],
      ),
    );
  }

  // ─── Input Form (T045) ────────────────────────────────────────────────

  Widget _buildInputForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Item name field
        TextField(
          controller: _itemNameController,
          decoration: InputDecoration(
            labelText: AppStrings.productName,
            hintText: AppStrings.productNameHint,
            filled: true,
            fillColor: AppColors.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.divider),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.divider),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
          ),
          style: AppTextStyles.bodyLarge,
          maxLength: 100,
        ),

        const SizedBox(height: AppSpacing.md),

        // Price field (numbers only)
        TextField(
          controller: _priceController,
          decoration: InputDecoration(
            labelText: AppStrings.productPrice,
            hintText: AppStrings.productPriceHint,
            filled: true,
            fillColor: AppColors.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.divider),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.divider),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            suffixText: 'ج.م',
          ),
          style: AppTextStyles.bodyLarge,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
        ),

        const SizedBox(height: AppSpacing.lg),

        // Analyze button
        GradientButton(
          onTap: _handleAnalyze,
          label: AppStrings.analyzeButton,
        ),
      ],
    );
  }

  void _handleAnalyze() {
    final itemName = _itemNameController.text.trim();
    final priceText = _priceController.text.trim();
    final price = double.tryParse(priceText) ?? 0;

    ref.read(canAffordProvider.notifier).analyze(
          itemName: itemName,
          itemPrice: price,
        );
  }

  // ─── Loading State (T046) ─────────────────────────────────────────────

  Widget _buildLoadingState() {
    return Column(
      children: [
        const SizedBox(height: AppSpacing.xl),

        // Pulsing brain icon
        AnimatedBuilder(
          animation: _pulseAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _pulseAnimation.value,
              child: const Icon(
                Icons.psychology,
                size: 80,
                color: AppColors.primary,
              ),
            );
          },
        ),

        const SizedBox(height: AppSpacing.lg),

        Text(
          AppStrings.analyzing,
          style: AppTextStyles.bodyLarge.copyWith(
            color: AppColors.textSecondary,
          ),
        ),

        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }

  // ─── Result Display (T047) ────────────────────────────────────────────

  Widget _buildResultDisplay(CanAffordAnalysis analysis) {
    final color = Color(int.parse(analysis.verdictColor.substring(1), radix: 16) + 0xFF000000);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Affordability meter
        AffordabilityMeter(score: analysis.affordabilityScore),

        const SizedBox(height: AppSpacing.lg),

        // Verdict (large Arabic text)
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: color.withValues(alpha: 0.3),
              width: 2,
            ),
          ),
          child: Column(
            children: [
              Text(
                analysis.verdict,
                style: AppTextStyles.h2.copyWith(
                  color: color,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.sm),

              // Detailed explanation
              Text(
                analysis.detailedExplanation,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),

              // Weeks to save (if applicable)
              if (analysis.weeksToSave != null) ...[
                const SizedBox(height: AppSpacing.md),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    'لو توفر: ${analysis.weeksToSave} أسبوع',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],

              // T050: Offline indicator
              if (!analysis.isAiGenerated) ...[
                const SizedBox(height: AppSpacing.md),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    '⚠️ نتيجة تقريبية (بدون إنترنت)',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.accent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.lg),

        // T048: Reset button
        OutlinedButton(
          onPressed: () {
            ref.read(canAffordProvider.notifier).reset();
            _itemNameController.clear();
            _priceController.clear();
          },
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primary,
            side: const BorderSide(color: AppColors.primary),
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          ),
          child: const Text('تحليل عنصر تاني'),
        ),
      ],
    );
  }

  // ─── Error State (T049) ───────────────────────────────────────────────

  Widget _buildErrorState(String message) {
    return Column(
      children: [
        const Icon(
          Icons.error_outline,
          size: 64,
          color: AppColors.danger,
        ),

        const SizedBox(height: AppSpacing.md),

        Text(
          message,
          style: AppTextStyles.bodyLarge.copyWith(
            color: AppColors.danger,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: AppSpacing.lg),

        // Retry button
        OutlinedButton(
          onPressed: () {
            ref.read(canAffordProvider.notifier).reset();
          },
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.danger,
            side: const BorderSide(color: AppColors.danger),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xl,
              vertical: AppSpacing.md,
            ),
          ),
          child: const Text('حاول تاني'),
        ),
      ],
    );
  }
}
