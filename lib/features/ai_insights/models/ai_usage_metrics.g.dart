// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_usage_metrics.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AIUsageMetricsImpl _$$AIUsageMetricsImplFromJson(Map<String, dynamic> json) =>
    _$AIUsageMetricsImpl(
      id: json['id'] as String,
      featureType: $enumDecode(_$AiFeatureTypeEnumMap, json['feature_type']),
      apiCallCount: (json['api_call_count'] as num).toInt(),
      tokensUsed: (json['tokens_used'] as num?)?.toInt(),
      responseTimeMs: (json['response_time_ms'] as num).toInt(),
      successStatus: json['success_status'] as bool,
      errorType: json['error_type'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
      userId: json['user_id'] as String,
    );

Map<String, dynamic> _$$AIUsageMetricsImplToJson(
        _$AIUsageMetricsImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'feature_type': instance.featureType.toJson(),
      'api_call_count': instance.apiCallCount,
      'tokens_used': instance.tokensUsed,
      'response_time_ms': instance.responseTimeMs,
      'success_status': instance.successStatus,
      'error_type': instance.errorType,
      'timestamp': instance.timestamp.toIso8601String(),
      'user_id': instance.userId,
    };

const _$AiFeatureTypeEnumMap = {
  AiFeatureType.canAfford: 'canAfford',
  AiFeatureType.receiptJudge: 'receiptJudge',
  AiFeatureType.monthlyInsights: 'monthlyInsights',
};
