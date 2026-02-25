import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums/ai_feature_type.dart';

part 'ai_usage_metrics.freezed.dart';
part 'ai_usage_metrics.g.dart';

/// AI Usage Metrics model for tracking API calls and performance
///
/// Phase 7: Polish & Cross-Cutting Concerns (T089)
/// Features:
/// - Track API call count and token usage
/// - Monitor response times
/// - Log success/failure status
/// - Categorize errors for analysis
@freezed
class AIUsageMetrics with _$AIUsageMetrics {
  const factory AIUsageMetrics({
    required String id,
    required AiFeatureType featureType,
    required int apiCallCount,
    int? tokensUsed,
    required int responseTimeMs,
    required bool successStatus,
    String? errorType, // "network", "rate_limit", "validation", "timeout", "unknown"
    required DateTime timestamp,
    required String userId,
  }) = _AIUsageMetrics;

  factory AIUsageMetrics.fromJson(Map<String, dynamic> json) =>
      _$AIUsageMetricsFromJson(json);

  /// Create with validation
  factory AIUsageMetrics.create({
    required String id,
    required AiFeatureType featureType,
    required int apiCallCount,
    int? tokensUsed,
    required int responseTimeMs,
    required bool successStatus,
    String? errorType,
    required DateTime timestamp,
    required String userId,
  }) {
    assert(
      id.isNotEmpty,
      'ID cannot be empty',
    );
    assert(
      apiCallCount >= 0,
      'API call count must be non-negative',
    );
    if (tokensUsed != null) {
      assert(
        tokensUsed >= 0,
        'Tokens used must be non-negative',
      );
    }
    assert(
      responseTimeMs >= 0,
      'Response time must be non-negative',
    );
    assert(
      userId.isNotEmpty,
      'User ID cannot be empty',
    );
    if (errorType != null) {
      assert(
        ['network', 'rate_limit', 'validation', 'timeout', 'unknown']
            .contains(errorType),
        'Error type must be one of: network, rate_limit, validation, timeout, unknown',
      );
    }

    return AIUsageMetrics(
      id: id,
      featureType: featureType,
      apiCallCount: apiCallCount,
      tokensUsed: tokensUsed,
      responseTimeMs: responseTimeMs,
      successStatus: successStatus,
      errorType: errorType,
      timestamp: timestamp,
      userId: userId,
    );
  }
}
