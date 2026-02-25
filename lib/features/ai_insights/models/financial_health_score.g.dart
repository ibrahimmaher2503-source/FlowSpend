// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'financial_health_score.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FinancialHealthScoreImpl _$$FinancialHealthScoreImplFromJson(
        Map<String, dynamic> json) =>
    _$FinancialHealthScoreImpl(
      score: (json['score'] as num).toInt(),
      budgetAdherence: (json['budget_adherence'] as num).toDouble(),
      savingsRate: (json['savings_rate'] as num).toDouble(),
      streakScore: (json['streak_score'] as num).toDouble(),
      goalProgress: (json['goal_progress'] as num).toDouble(),
      ratingLabel: json['rating_label'] as String,
      lastCalculatedAt: DateTime.parse(json['last_calculated_at'] as String),
      userId: json['user_id'] as String,
    );

Map<String, dynamic> _$$FinancialHealthScoreImplToJson(
        _$FinancialHealthScoreImpl instance) =>
    <String, dynamic>{
      'score': instance.score,
      'budget_adherence': instance.budgetAdherence,
      'savings_rate': instance.savingsRate,
      'streak_score': instance.streakScore,
      'goal_progress': instance.goalProgress,
      'rating_label': instance.ratingLabel,
      'last_calculated_at': instance.lastCalculatedAt.toIso8601String(),
      'user_id': instance.userId,
    };
