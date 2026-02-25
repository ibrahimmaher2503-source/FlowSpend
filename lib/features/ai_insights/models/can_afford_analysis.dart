import 'package:freezed_annotation/freezed_annotation.dart';

part 'can_afford_analysis.freezed.dart';
part 'can_afford_analysis.g.dart';

@freezed
class CanAffordAnalysis with _$CanAffordAnalysis {
  const CanAffordAnalysis._();

  const factory CanAffordAnalysis({
    required String itemName,
    required double itemPrice,
    required int affordabilityScore,
    required String verdict,
    required String detailedExplanation,
    int? weeksToSave,
    required DateTime generatedAt,
    required String userId,
    required bool isAiGenerated,
  }) = _CanAffordAnalysis;

  factory CanAffordAnalysis.fromJson(Map<String, dynamic> json) =>
      _$CanAffordAnalysisFromJson(json);

  // ─── Validation Factory ───────────────────────────────────────────────

  factory CanAffordAnalysis.create({
    required String itemName,
    required double itemPrice,
    required int affordabilityScore,
    required String verdict,
    required String detailedExplanation,
    int? weeksToSave,
    required DateTime generatedAt,
    required String userId,
    required bool isAiGenerated,
  }) {
    assert(
      itemName.trim().isNotEmpty && itemName.length <= 100,
      'Item name must be 1-100 characters',
    );
    assert(
      itemPrice > 0 && itemPrice <= 10000000,
      'Item price must be > 0 and ≤ 10M EGP',
    );
    assert(
      affordabilityScore >= 0 && affordabilityScore <= 100,
      'Score must be 0-100',
    );
    assert(
      ['قدر تشتريه دلوقتي', 'مش قادر دلوقتي', 'ممكن بس خطر']
          .contains(verdict),
      'Invalid verdict',
    );
    assert(
      detailedExplanation.length >= 10 &&
          detailedExplanation.length <= 500,
      'Explanation must be 10-500 characters',
    );
    if (weeksToSave != null) {
      assert(weeksToSave >= 0, 'weeksToSave must be ≥ 0');
    }

    return CanAffordAnalysis(
      itemName: itemName,
      itemPrice: itemPrice,
      affordabilityScore: affordabilityScore,
      verdict: verdict,
      detailedExplanation: detailedExplanation,
      weeksToSave: weeksToSave,
      generatedAt: generatedAt,
      userId: userId,
      isAiGenerated: isAiGenerated,
    );
  }

  // ─── Getters ──────────────────────────────────────────────────────────

  /// Returns the color associated with the verdict
  /// - Green: Can afford now
  /// - Amber: Risky but possible
  /// - Red: Cannot afford
  String get verdictColor {
    if (verdict == 'قدر تشتريه دلوقتي') return '#10B981'; // success
    if (verdict == 'ممكن بس خطر') return '#F59E0B'; // accent/amber
    return '#EF4444'; // danger/red
  }

  /// Returns the score color
  /// Same logic as Financial Health Score
  String get scoreColor {
    if (affordabilityScore >= 70) return '#10B981'; // green
    if (affordabilityScore >= 40) return '#F59E0B'; // amber
    return '#EF4444'; // red
  }
}
