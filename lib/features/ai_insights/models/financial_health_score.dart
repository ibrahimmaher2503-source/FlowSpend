import 'package:freezed_annotation/freezed_annotation.dart';

part 'financial_health_score.freezed.dart';
part 'financial_health_score.g.dart';

@freezed
class FinancialHealthScore with _$FinancialHealthScore {
  const FinancialHealthScore._();

  const factory FinancialHealthScore({
    required int score,
    required double budgetAdherence,
    required double savingsRate,
    required double streakScore,
    required double goalProgress,
    required String ratingLabel,
    required DateTime lastCalculatedAt,
    required String userId,
  }) = _FinancialHealthScore;

  factory FinancialHealthScore.fromJson(Map<String, dynamic> json) =>
      _$FinancialHealthScoreFromJson(json);

  // ─── Validation Factory ───────────────────────────────────────────────

  factory FinancialHealthScore.create({
    required int score,
    required double budgetAdherence,
    required double savingsRate,
    required double streakScore,
    required double goalProgress,
    required String ratingLabel,
    required DateTime lastCalculatedAt,
    required String userId,
  }) {
    assert(score >= 0 && score <= 100, 'Score must be 0-100');
    assert(
      budgetAdherence >= 0 && budgetAdherence <= 30,
      'Budget adherence must be 0-30',
    );
    assert(
      savingsRate >= 0 && savingsRate <= 30,
      'Savings rate must be 0-30',
    );
    assert(
      streakScore >= 0 && streakScore <= 20,
      'Streak score must be 0-20',
    );
    assert(
      goalProgress >= 0 && goalProgress <= 20,
      'Goal progress must be 0-20',
    );
    assert(
      ['ضعيف', 'متوسط', 'جيد', 'ممتاز'].contains(ratingLabel),
      'Invalid rating label',
    );
    assert(
      !lastCalculatedAt.isAfter(DateTime.now()),
      'lastCalculatedAt cannot be future date',
    );

    return FinancialHealthScore(
      score: score,
      budgetAdherence: budgetAdherence,
      savingsRate: savingsRate,
      streakScore: streakScore,
      goalProgress: goalProgress,
      ratingLabel: ratingLabel,
      lastCalculatedAt: lastCalculatedAt,
      userId: userId,
    );
  }

  // ─── Getters ──────────────────────────────────────────────────────────

  /// Returns the color associated with the current score rating
  /// - Red (<40): Poor financial health
  /// - Amber (40-69): Fair financial health
  /// - Green (70-100): Good to excellent financial health
  String get scoreColor {
    if (score < 40) return '#EF4444'; // danger
    if (score < 70) return '#F59E0B'; // accent/amber
    return '#10B981'; // success/green
  }

  /// Returns true if the user has insufficient transaction history
  /// Requires at least 7 days of data for accurate score calculation
  bool get isIncomplete => lastCalculatedAt
      .isBefore(DateTime.now().subtract(const Duration(days: 7)));
}
