import 'dart:developer' as developer;
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/app_strings.dart';
import '../models/receipt_commentary.dart';

// ─── State ────────────────────────────────────────────────────────────────────

sealed class ReceiptJudgeState {
  const ReceiptJudgeState();
}

class ReceiptJudgeInitial extends ReceiptJudgeState {
  const ReceiptJudgeInitial();
}

class ReceiptJudgeLoading extends ReceiptJudgeState {
  final String message; // "جاري قراءة الفاتورة...", "جاري التحليل..."
  const ReceiptJudgeLoading(this.message);
}

class ReceiptJudgeSuccess extends ReceiptJudgeState {
  final ReceiptCommentary commentary;
  const ReceiptJudgeSuccess(this.commentary);
}

class ReceiptJudgeError extends ReceiptJudgeState {
  final String message;
  const ReceiptJudgeError(this.message);
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final receiptJudgeProvider =
    NotifierProvider<ReceiptJudgeNotifier, ReceiptJudgeState>(
  ReceiptJudgeNotifier.new,
);

// ─── Notifier ─────────────────────────────────────────────────────────────────

class ReceiptJudgeNotifier extends Notifier<ReceiptJudgeState> {
  @override
  ReceiptJudgeState build() => const ReceiptJudgeInitial();

  // ─── Public API ───────────────────────────────────────────────────────

  /// T057: Pick receipt image from camera or gallery
  Future<void> pickReceiptImage({required bool fromCamera}) async {
    final picker = ImagePicker();

    try {
      final XFile? image = await picker.pickImage(
        source: fromCamera ? ImageSource.camera : ImageSource.gallery,
        imageQuality: 85, // Compress to ~2MB
        maxWidth: 1920,
        maxHeight: 1920,
      );

      if (image == null) {
        // User cancelled
        return;
      }

      // Process the receipt
      await _processReceipt(File(image.path));
    } catch (e) {
      state = const ReceiptJudgeError(AppStrings.cameraError);
    }
  }

  /// Reset to initial state
  void reset() {
    state = const ReceiptJudgeInitial();
  }

  /// T061: Share commentary with receipt preview
  Future<void> shareCommentary(ReceiptCommentary commentary) async {
    try {
      final shareText = '''
${commentary.aiCommentary} ${commentary.emojiUsed}

${AppStrings.total}: ${commentary.ocrExtractedData.totalAmount?.toStringAsFixed(2) ?? 'غير محدد'} ${AppStrings.egp}

${AppStrings.flowspendTagline}
''';

      await Share.share(shareText);
    } catch (e) {
      state = const ReceiptJudgeError(AppStrings.shareError);
    }
  }

  // ─── OCR Processing (T058) ────────────────────────────────────────────

  Future<void> _processReceipt(File imageFile) async {
    state = const ReceiptJudgeLoading(AppStrings.readingReceipt);

    try {
      // T058: Call OCR service for dual-script recognition
      // TODO: Integrate with actual OcrService
      final ocrData = await _mockOcrProcessing(imageFile);

      if (ocrData == null) {
        // T062: OCR failed to extract data
        state = const ReceiptJudgeError(
          AppStrings.cannotReadReceipt,
        );
        return;
      }

      // Move to AI commentary generation
      await _generateCommentary(imageFile.path, ocrData);
    } catch (e) {
      state = const ReceiptJudgeError(AppStrings.cannotReadReceipt);
    }
  }

  /// Mock OCR processing (will be replaced with OcrService integration)
  Future<OcrExtractedData?> _mockOcrProcessing(File imageFile) async {
    await Future.delayed(const Duration(seconds: 2));

    // Mock extracted data
    return OcrExtractedData.create(
      rawText: 'CARREFOUR\nمياه نستله 12×1.5ل  85.00 ج.م\nبطاطس ليز 50 جم  12.50 ج.م\nشوكولاتة كيت كات  18.00 ج.م\nالمجموع: 115.50 ج.م',
      items: [
        const ReceiptItem(name: 'مياه نستله 12×1.5ل', price: 85.00, quantity: 1),
        const ReceiptItem(name: 'بطاطس ليز 50 جم', price: 12.50, quantity: 1),
        const ReceiptItem(name: 'شوكولاتة كيت كات', price: 18.00, quantity: 1),
      ],
      totalAmount: 115.50,
      merchant: 'CARREFOUR',
      receiptDate: DateTime.now(),
    );
  }

  // ─── AI Commentary Generation (T059) ──────────────────────────────────

  Future<void> _generateCommentary(
    String imagePath,
    OcrExtractedData ocrData,
  ) async {
    state = const ReceiptJudgeLoading(AppStrings.analyzingReceipt);

    try {
      // T059: Call Gemini API with OCR data + spending patterns
      // TODO: Integrate with actual AiService
      final commentary = await _mockAiCommentary(imagePath, ocrData);

      state = ReceiptJudgeSuccess(commentary);

      // T060: Save to Supabase and cache
      await _saveToSupabase(commentary);
    } catch (e) {
      state = const ReceiptJudgeError(AppStrings.analysisError);
    }
  }

  /// Mock AI commentary generation (will be replaced with AiService integration)
  Future<ReceiptCommentary> _mockAiCommentary(
    String imagePath,
    OcrExtractedData ocrData,
  ) async {
    await Future.delayed(const Duration(seconds: 2));

    // Determine rating based on items
    final totalAmount = ocrData.totalAmount ?? 0;
    final hasSnacks = ocrData.items.any(
      (item) =>
          item.name.contains('شوكولاتة') ||
          item.name.contains('بطاطس') ||
          item.name.contains('ليز'),
    );

    String ratingBadge;
    String commentary;
    String emoji;

    if (hasSnacks && totalAmount < 50) {
      ratingBadge = 'Justified';
      commentary = 'ماشي الحال، شوية سناكس مش هتخرب ميزانية! بس خلي بالك من الإدمان 😅';
      emoji = '😌';
    } else if (hasSnacks && totalAmount > 100) {
      ratingBadge = 'Questionable';
      commentary = 'شوكولاتة بـ ١٨ جنيه؟ كنت ممكن تشتري ٣ كيت كات من البقال بنفس المبلغ! 🤔';
      emoji = '🤨';
    } else if (totalAmount > 200) {
      ratingBadge = 'Wasteful';
      commentary = 'فاتورة كريمة يا باشا! إنت بتفتح سوبرماركت جديد ولا إيه؟ 😂';
      emoji = '🤑';
    } else {
      ratingBadge = 'Justified';
      commentary = 'فاتورة معقولة، إنت على الطريق الصح! استمر كده 💪';
      emoji = '👍';
    }

    return ReceiptCommentary.create(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      receiptImageUrl: imagePath,
      ocrExtractedData: ocrData,
      aiCommentary: commentary,
      emojiUsed: emoji,
      ratingBadge: ratingBadge,
      generatedAt: DateTime.now(),
      userId: 'current_user', // TODO: Get from auth
    );
  }

  // ─── Persistence (T060) ───────────────────────────────────────────────

  Future<void> _saveToSupabase(ReceiptCommentary commentary) async {
    try {
      // TODO: Integrate with Supabase repository
      // await supabase.from('receipt_commentaries').insert(commentary.toJson());

      // TODO: Cache last 10 in Hive
      // final box = await Hive.openBox<HiveReceiptCommentary>('receipt_commentaries');
      // box.add(HiveReceiptCommentary.fromMap(commentary.toJson()));

      // For now, just log
      developer.log('✓ Receipt commentary saved: ${commentary.id}');
    } catch (e) {
      // Non-blocking error - commentary already shown to user
      developer.log('⚠ Failed to save commentary to Supabase: $e');
    }
  }

  // ─── Helpers ──────────────────────────────────────────────────────────

  String _getRatingArabic(String ratingBadge) {
    switch (ratingBadge) {
      case 'Justified':
        return 'معقول ✓';
      case 'Questionable':
        return 'مشكوك فيه ⚠';
      case 'Wasteful':
        return 'إسراف ✗';
      default:
        return ratingBadge;
    }
  }
}
