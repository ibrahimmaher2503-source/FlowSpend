import '../constants/app_strings.dart';

/// AI Feature type for usage metrics tracking
///
/// Phase 7: Polish & Cross-Cutting Concerns
enum AiFeatureType {
  canAfford,
  receiptJudge,
  monthlyInsights;

  // ─── JSON Serialization ───────────────────────────────────────────────

  String toJson() {
    switch (this) {
      case AiFeatureType.canAfford:
        return 'can_afford';
      case AiFeatureType.receiptJudge:
        return 'receipt_judge';
      case AiFeatureType.monthlyInsights:
        return 'monthly_insights';
    }
  }

  static AiFeatureType fromJson(String value) {
    switch (value) {
      case 'can_afford':
        return AiFeatureType.canAfford;
      case 'receipt_judge':
        return AiFeatureType.receiptJudge;
      case 'monthly_insights':
        return AiFeatureType.monthlyInsights;
      default:
        throw ArgumentError('Unknown AiFeatureType: $value');
    }
  }

  // ─── Arabic Display Label ─────────────────────────────────────────────

  String toArabicLabel() {
    switch (this) {
      case AiFeatureType.canAfford:
        return AppStrings.canIAffordTitle;
      case AiFeatureType.receiptJudge:
        return AppStrings.receiptJudgeTitle;
      case AiFeatureType.monthlyInsights:
        return AppStrings.monthlyInsightsTitle;
    }
  }
}
