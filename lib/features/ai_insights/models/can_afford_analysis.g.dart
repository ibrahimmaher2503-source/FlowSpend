// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'can_afford_analysis.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CanAffordAnalysisImpl _$$CanAffordAnalysisImplFromJson(
        Map<String, dynamic> json) =>
    _$CanAffordAnalysisImpl(
      itemName: json['item_name'] as String,
      itemPrice: (json['item_price'] as num).toDouble(),
      affordabilityScore: (json['affordability_score'] as num).toInt(),
      verdict: json['verdict'] as String,
      detailedExplanation: json['detailed_explanation'] as String,
      weeksToSave: (json['weeks_to_save'] as num?)?.toInt(),
      generatedAt: DateTime.parse(json['generated_at'] as String),
      userId: json['user_id'] as String,
      isAiGenerated: json['is_ai_generated'] as bool,
    );

Map<String, dynamic> _$$CanAffordAnalysisImplToJson(
        _$CanAffordAnalysisImpl instance) =>
    <String, dynamic>{
      'item_name': instance.itemName,
      'item_price': instance.itemPrice,
      'affordability_score': instance.affordabilityScore,
      'verdict': instance.verdict,
      'detailed_explanation': instance.detailedExplanation,
      'weeks_to_save': instance.weeksToSave,
      'generated_at': instance.generatedAt.toIso8601String(),
      'user_id': instance.userId,
      'is_ai_generated': instance.isAiGenerated,
    };
