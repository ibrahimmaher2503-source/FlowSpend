import 'package:hive/hive.dart';

part 'hive_financial_health_score.g.dart';

@HiveType(typeId: 30)
class HiveFinancialHealthScore extends HiveObject {
  @HiveField(0)
  final int score;

  @HiveField(1)
  final double budgetAdherence;

  @HiveField(2)
  final double savingsRate;

  @HiveField(3)
  final double streakScore;

  @HiveField(4)
  final double goalProgress;

  @HiveField(5)
  final String ratingLabel;

  @HiveField(6)
  final DateTime lastCalculatedAt;

  @HiveField(7)
  final String userId;

  HiveFinancialHealthScore({
    required this.score,
    required this.budgetAdherence,
    required this.savingsRate,
    required this.streakScore,
    required this.goalProgress,
    required this.ratingLabel,
    required this.lastCalculatedAt,
    required this.userId,
  });

  /// Convert to Map compatible with FinancialHealthScore.fromJson()
  Map<String, dynamic> toMap() {
    return {
      'score': score,
      'budget_adherence': budgetAdherence,
      'savings_rate': savingsRate,
      'streak_score': streakScore,
      'goal_progress': goalProgress,
      'rating_label': ratingLabel,
      'last_calculated_at': lastCalculatedAt.toIso8601String(),
      'user_id': userId,
    };
  }

  /// Create from FinancialHealthScore.toJson() output
  factory HiveFinancialHealthScore.fromMap(Map<String, dynamic> map) {
    return HiveFinancialHealthScore(
      score: map['score'] as int,
      budgetAdherence: (map['budget_adherence'] as num).toDouble(),
      savingsRate: (map['savings_rate'] as num).toDouble(),
      streakScore: (map['streak_score'] as num).toDouble(),
      goalProgress: (map['goal_progress'] as num).toDouble(),
      ratingLabel: map['rating_label'] as String,
      lastCalculatedAt: DateTime.parse(map['last_calculated_at'] as String),
      userId: map['user_id'] as String,
    );
  }
}
