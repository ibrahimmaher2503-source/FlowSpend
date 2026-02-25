// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'monthly_insight.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MonthlyInsightImpl _$$MonthlyInsightImplFromJson(Map<String, dynamic> json) =>
    _$MonthlyInsightImpl(
      id: json['id'] as String,
      insightType: $enumDecode(_$InsightTypeEnumMap, json['insight_type']),
      title: json['title'] as String,
      description: json['description'] as String,
      calculatedImpact: (json['calculated_impact'] as num?)?.toDouble(),
      icon: json['icon'] as String?,
      accentColor: json['accent_color'] as String?,
      generatedAt: DateTime.parse(json['generated_at'] as String),
      userId: json['user_id'] as String,
    );

Map<String, dynamic> _$$MonthlyInsightImplToJson(
        _$MonthlyInsightImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'insight_type': instance.insightType.toJson(),
      'title': instance.title,
      'description': instance.description,
      'calculated_impact': instance.calculatedImpact,
      'icon': instance.icon,
      'accent_color': instance.accentColor,
      'generated_at': instance.generatedAt.toIso8601String(),
      'user_id': instance.userId,
    };

const _$InsightTypeEnumMap = {
  InsightType.savingsOpportunity: 'savingsOpportunity',
  InsightType.positivePattern: 'positivePattern',
};
