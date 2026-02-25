import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/enums/insight_type.dart';

part 'monthly_insight.freezed.dart';
part 'monthly_insight.g.dart';

/// Monthly Insight model - AI-generated personalized financial insights
///
/// User Story 4: Monthly Insights Feed
/// Features:
/// - Pattern analysis from transaction data
/// - AI-enhanced recommendations
/// - Calculated financial impact
/// - Type-based color coding (yellow/purple)
@freezed
class MonthlyInsight with _$MonthlyInsight {
  const factory MonthlyInsight({
    required String id,
    required InsightType insightType,
    required String title,
    required String description,
    double? calculatedImpact, // EGP amount (savings opportunity) or % improvement
    String? icon, // Icon name (optional override, defaults to insightType.icon)
    String? accentColor, // Hex color (optional override, defaults to insightType.color)
    required DateTime generatedAt,
    required String userId,
  }) = _MonthlyInsight;

  factory MonthlyInsight.fromJson(Map<String, dynamic> json) =>
      _$MonthlyInsightFromJson(json);

  /// Create with validation
  factory MonthlyInsight.create({
    required String id,
    required InsightType insightType,
    required String title,
    required String description,
    double? calculatedImpact,
    String? icon,
    String? accentColor,
    required DateTime generatedAt,
    required String userId,
  }) {
    assert(
      id.isNotEmpty,
      'ID cannot be empty',
    );
    assert(
      title.isNotEmpty && title.length <= 100,
      'Title must be 1-100 characters',
    );
    assert(
      description.isNotEmpty && description.length <= 500,
      'Description must be 1-500 characters',
    );
    assert(
      userId.isNotEmpty,
      'User ID cannot be empty',
    );
    if (calculatedImpact != null) {
      assert(
        calculatedImpact >= 0,
        'Calculated impact must be non-negative',
      );
    }

    return MonthlyInsight(
      id: id,
      insightType: insightType,
      title: title,
      description: description,
      calculatedImpact: calculatedImpact,
      icon: icon,
      accentColor: accentColor,
      generatedAt: generatedAt,
      userId: userId,
    );
  }
}
