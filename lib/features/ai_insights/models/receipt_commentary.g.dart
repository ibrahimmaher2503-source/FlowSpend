// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receipt_commentary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReceiptItemImpl _$$ReceiptItemImplFromJson(Map<String, dynamic> json) =>
    _$ReceiptItemImpl(
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$$ReceiptItemImplToJson(_$ReceiptItemImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'price': instance.price,
      'quantity': instance.quantity,
    };

_$OcrExtractedDataImpl _$$OcrExtractedDataImplFromJson(
        Map<String, dynamic> json) =>
    _$OcrExtractedDataImpl(
      rawText: json['raw_text'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => ReceiptItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalAmount: (json['total_amount'] as num?)?.toDouble(),
      merchant: json['merchant'] as String?,
      receiptDate: json['receipt_date'] == null
          ? null
          : DateTime.parse(json['receipt_date'] as String),
    );

Map<String, dynamic> _$$OcrExtractedDataImplToJson(
        _$OcrExtractedDataImpl instance) =>
    <String, dynamic>{
      'raw_text': instance.rawText,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total_amount': instance.totalAmount,
      'merchant': instance.merchant,
      'receipt_date': instance.receiptDate?.toIso8601String(),
    };

_$ReceiptCommentaryImpl _$$ReceiptCommentaryImplFromJson(
        Map<String, dynamic> json) =>
    _$ReceiptCommentaryImpl(
      id: json['id'] as String,
      receiptImageUrl: json['receipt_image_url'] as String,
      ocrExtractedData: OcrExtractedData.fromJson(
          json['ocr_extracted_data'] as Map<String, dynamic>),
      aiCommentary: json['ai_commentary'] as String,
      emojiUsed: json['emoji_used'] as String,
      ratingBadge: json['rating_badge'] as String,
      generatedAt: DateTime.parse(json['generated_at'] as String),
      userId: json['user_id'] as String,
      isDeleted: json['is_deleted'] as bool? ?? false,
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
    );

Map<String, dynamic> _$$ReceiptCommentaryImplToJson(
        _$ReceiptCommentaryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'receipt_image_url': instance.receiptImageUrl,
      'ocr_extracted_data': instance.ocrExtractedData.toJson(),
      'ai_commentary': instance.aiCommentary,
      'emoji_used': instance.emojiUsed,
      'rating_badge': instance.ratingBadge,
      'generated_at': instance.generatedAt.toIso8601String(),
      'user_id': instance.userId,
      'is_deleted': instance.isDeleted,
      'deleted_at': instance.deletedAt?.toIso8601String(),
    };
