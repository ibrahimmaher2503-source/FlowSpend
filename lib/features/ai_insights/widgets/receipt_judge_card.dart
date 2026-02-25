import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/gradient_button.dart';
import '../models/receipt_commentary.dart';
import '../providers/receipt_judge_provider.dart';

/// Receipt Judge card widget with photo upload and AI commentary
///
/// Features (T063-T070):
/// - Camera/gallery image picker (T063-T064)
/// - OCR processing loading state (T065)
/// - AI commentary in speech bubble (T066)
/// - Share functionality (T067)
/// - Receipt history view (T068)
/// - Swipe-to-delete (T069)
class ReceiptJudgeCard extends ConsumerWidget {
  const ReceiptJudgeCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(receiptJudgeProvider);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.receiptJudgeTitle,
                style: AppTextStyles.h3,
              ),
              if (state is ReceiptJudgeSuccess)
                IconButton(
                  onPressed: () => _showHistoryBottomSheet(context, ref),
                  icon: const Icon(Icons.history, color: AppColors.textSecondary),
                  tooltip: AppStrings.viewHistory,
                ),
            ],
          ),

          const SizedBox(height: AppSpacing.lg),

          // T063-T070: Switch between states
          switch (state) {
            ReceiptJudgeInitial() => _buildInitialState(context, ref),
            ReceiptJudgeLoading(:final message) => _buildLoadingState(message),
            ReceiptJudgeSuccess(:final commentary) =>
              _buildResultDisplay(context, ref, commentary),
            ReceiptJudgeError(:final message) => _buildErrorState(ref, message),
          },
        ],
      ),
    );
  }

  // ─── Initial State (T063) ─────────────────────────────────────────────

  Widget _buildInitialState(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Example commentary bubble
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.divider),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '🤔',
                style: TextStyle(fontSize: 32),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.uploadReceiptPrompt,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      AppStrings.uploadReceiptDescription,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.lg),

        // Upload button
        GradientButton(
          onTap: () => _showImageSourceBottomSheet(context, ref),
          label: '${AppStrings.uploadNewReceipt} 📸',
        ),
      ],
    );
  }

  // ─── Image Source Bottom Sheet (T064) ─────────────────────────────────

  void _showImageSourceBottomSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Sheet handle
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.divider,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                Text(
                  AppStrings.selectImageSource,
                  style: AppTextStyles.h3,
                ),

                const SizedBox(height: AppSpacing.lg),

                // Camera option
                ListTile(
                  leading: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      color: AppColors.primary,
                    ),
                  ),
                  title: Text(
                    AppStrings.takePhoto,
                    style: AppTextStyles.bodyLarge,
                  ),
                  subtitle: Text(
                    AppStrings.useCamera,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    ref
                        .read(receiptJudgeProvider.notifier)
                        .pickReceiptImage(fromCamera: true);
                  },
                ),

                const SizedBox(height: AppSpacing.sm),

                // Gallery option
                ListTile(
                  leading: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.photo_library,
                      color: AppColors.secondary,
                    ),
                  ),
                  title: Text(
                    AppStrings.chooseFromGallery,
                    style: AppTextStyles.bodyLarge,
                  ),
                  subtitle: Text(
                    AppStrings.selectFromDevice,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textMuted,
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    ref
                        .read(receiptJudgeProvider.notifier)
                        .pickReceiptImage(fromCamera: false);
                  },
                ),

                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
        );
      },
    );
  }

  // ─── Loading State (T065) ─────────────────────────────────────────────

  Widget _buildLoadingState(String message) {
    return Column(
      children: [
        const SizedBox(height: AppSpacing.xl),

        // Receipt icon with shimmer
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(
            Icons.receipt_long,
            size: 48,
            color: AppColors.primary,
          ),
        ),

        const SizedBox(height: AppSpacing.lg),

        Text(
          message,
          style: AppTextStyles.bodyLarge.copyWith(
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: AppSpacing.md),

        const CircularProgressIndicator(),

        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }

  // ─── Result Display (T066) ────────────────────────────────────────────

  Widget _buildResultDisplay(
    BuildContext context,
    WidgetRef ref,
    ReceiptCommentary commentary,
  ) {
    final ratingColor = _getRatingColor(commentary.ratingBadge);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Receipt thumbnail
        if (commentary.receiptImageUrl.isNotEmpty)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              File(commentary.receiptImageUrl),
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

        const SizedBox(height: AppSpacing.lg),

        // Commentary speech bubble (RTL with left-pointing tail)
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: ratingColor.withValues(alpha: 0.3),
              width: 2,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Emoji + Commentary
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    commentary.emojiUsed,
                    style: const TextStyle(fontSize: 32),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      commentary.aiCommentary,
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.textPrimary,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.md),

              // Rating badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: ratingColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _getRatingIcon(commentary.ratingBadge),
                      size: 16,
                      color: ratingColor,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      _getRatingArabic(commentary.ratingBadge),
                      style: AppTextStyles.bodySmall.copyWith(
                        color: ratingColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              // Total amount (if available)
              if (commentary.ocrExtractedData.totalAmount != null) ...[
                const SizedBox(height: AppSpacing.md),
                Text(
                  '${AppStrings.total}: ${commentary.ocrExtractedData.totalAmount!.toStringAsFixed(2)} ${AppStrings.egp}',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.lg),

        // Action buttons row
        Row(
          children: [
            // T067: Share button
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  ref
                      .read(receiptJudgeProvider.notifier)
                      .shareCommentary(commentary);
                },
                icon: const Icon(Icons.share),
                label: const Text('شارك'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.primary),
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                ),
              ),
            ),

            const SizedBox(width: AppSpacing.md),

            // Analyze another receipt button
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  ref.read(receiptJudgeProvider.notifier).reset();
                },
                icon: const Icon(Icons.add_photo_alternate),
                label: const Text('فاتورة تانية'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.secondary,
                  side: const BorderSide(color: AppColors.secondary),
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ─── Error State (T062) ───────────────────────────────────────────────

  Widget _buildErrorState(WidgetRef ref, String message) {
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
            ref.read(receiptJudgeProvider.notifier).reset();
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

  // ─── Receipt History Bottom Sheet (T068-T069) ─────────────────────────

  void _showHistoryBottomSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return SafeArea(
              child: Column(
                children: [
                  // Sheet handle
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.divider,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                    child: Text(
                      AppStrings.previousReceipts,
                      style: AppTextStyles.h3,
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                      itemCount: 3, // TODO: Load from Hive cache (last 10)
                      itemBuilder: (context, index) {
                        // T069: Swipe-to-delete gesture (placeholder)
                        return _buildHistoryItem(index);
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildHistoryItem(int index) {
    // TODO: Load actual data from cache
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          // Receipt thumbnail placeholder
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.receipt_long,
              color: AppColors.textMuted,
            ),
          ),

          const SizedBox(width: AppSpacing.md),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'فاتورة #${index + 1}',
                  style: AppTextStyles.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'منذ يومين',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),

          // Delete icon
          IconButton(
            onPressed: () {
              // TODO: Implement soft delete (isDeleted=true)
            },
            icon: const Icon(Icons.delete_outline),
            color: AppColors.danger,
          ),
        ],
      ),
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────

  Color _getRatingColor(String ratingBadge) {
    switch (ratingBadge) {
      case 'Justified':
        return AppColors.success;
      case 'Questionable':
        return AppColors.accent;
      case 'Wasteful':
        return AppColors.danger;
      default:
        return AppColors.textMuted;
    }
  }

  IconData _getRatingIcon(String ratingBadge) {
    switch (ratingBadge) {
      case 'Justified':
        return Icons.check_circle;
      case 'Questionable':
        return Icons.warning;
      case 'Wasteful':
        return Icons.cancel;
      default:
        return Icons.info;
    }
  }

  String _getRatingArabic(String ratingBadge) {
    switch (ratingBadge) {
      case 'Justified':
        return AppStrings.ratingJustified;
      case 'Questionable':
        return AppStrings.ratingQuestionable;
      case 'Wasteful':
        return AppStrings.ratingWasteful;
      default:
        return ratingBadge;
    }
  }
}
