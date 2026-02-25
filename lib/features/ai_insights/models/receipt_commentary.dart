import 'package:freezed_annotation/freezed_annotation.dart';

part 'receipt_commentary.freezed.dart';
part 'receipt_commentary.g.dart';

// ─── Receipt Item ─────────────────────────────────────────────────────────────

/// Individual line item extracted from receipt
@freezed
class ReceiptItem with _$ReceiptItem {
  const factory ReceiptItem({
    required String name,
    required double price,
    @Default(1) int quantity,
  }) = _ReceiptItem;

  factory ReceiptItem.fromJson(Map<String, dynamic> json) =>
      _$ReceiptItemFromJson(json);
}

// ─── OCR Extracted Data ───────────────────────────────────────────────────────

/// Structured data extracted from receipt via OCR
@freezed
class OcrExtractedData with _$OcrExtractedData {
  const factory OcrExtractedData({
    required String rawText,
    required List<ReceiptItem> items,
    double? totalAmount,
    String? merchant,
    DateTime? receiptDate,
  }) = _OcrExtractedData;

  factory OcrExtractedData.fromJson(Map<String, dynamic> json) =>
      _$OcrExtractedDataFromJson(json);

  /// Create with validation
  factory OcrExtractedData.create({
    required String rawText,
    required List<ReceiptItem> items,
    double? totalAmount,
    String? merchant,
    DateTime? receiptDate,
  }) {
    assert(
      rawText.isNotEmpty,
      'Raw text cannot be empty',
    );
    assert(
      items.isNotEmpty,
      'Must have at least one item extracted',
    );

    return OcrExtractedData(
      rawText: rawText,
      items: items,
      totalAmount: totalAmount,
      merchant: merchant,
      receiptDate: receiptDate,
    );
  }
}

// ─── Receipt Commentary ───────────────────────────────────────────────────────

/// AI-generated commentary about a receipt with OCR data
///
/// User Story 3: Receipt Judge
/// Features:
/// - Photo upload → OCR processing → AI commentary
/// - Humorous Arabic commentary with emoji and rating
/// - Share functionality
/// - Receipt history with soft delete
@freezed
class ReceiptCommentary with _$ReceiptCommentary {
  const factory ReceiptCommentary({
    required String id,
    required String receiptImageUrl,
    required OcrExtractedData ocrExtractedData,
    required String aiCommentary,
    required String emojiUsed,
    required String ratingBadge, // "Justified", "Questionable", "Wasteful"
    required DateTime generatedAt,
    required String userId,
    @Default(false) bool isDeleted,
    DateTime? deletedAt,
  }) = _ReceiptCommentary;

  factory ReceiptCommentary.fromJson(Map<String, dynamic> json) =>
      _$ReceiptCommentaryFromJson(json);

  /// Create with validation
  factory ReceiptCommentary.create({
    required String id,
    required String receiptImageUrl,
    required OcrExtractedData ocrExtractedData,
    required String aiCommentary,
    required String emojiUsed,
    required String ratingBadge,
    required DateTime generatedAt,
    required String userId,
    bool isDeleted = false,
    DateTime? deletedAt,
  }) {
    assert(
      id.isNotEmpty,
      'ID cannot be empty',
    );
    assert(
      receiptImageUrl.isNotEmpty,
      'Receipt image URL cannot be empty',
    );
    assert(
      aiCommentary.isNotEmpty,
      'AI commentary cannot be empty',
    );
    assert(
      ['Justified', 'Questionable', 'Wasteful'].contains(ratingBadge),
      'Rating badge must be Justified, Questionable, or Wasteful',
    );
    assert(
      userId.isNotEmpty,
      'User ID cannot be empty',
    );

    return ReceiptCommentary(
      id: id,
      receiptImageUrl: receiptImageUrl,
      ocrExtractedData: ocrExtractedData,
      aiCommentary: aiCommentary,
      emojiUsed: emojiUsed,
      ratingBadge: ratingBadge,
      generatedAt: generatedAt,
      userId: userId,
      isDeleted: isDeleted,
      deletedAt: deletedAt,
    );
  }
}
