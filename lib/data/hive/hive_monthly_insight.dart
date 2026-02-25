import 'package:hive/hive.dart';

part 'hive_monthly_insight.g.dart';

@HiveType(typeId: 31)
class HiveMonthlyInsight extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String insightType;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final String description;

  @HiveField(4)
  final double calculatedImpact;

  @HiveField(5)
  final String icon;

  @HiveField(6)
  final String accentColor;

  @HiveField(7)
  final DateTime generatedAt;

  @HiveField(8)
  final String userId;

  HiveMonthlyInsight({
    required this.id,
    required this.insightType,
    required this.title,
    required this.description,
    required this.calculatedImpact,
    required this.icon,
    required this.accentColor,
    required this.generatedAt,
    required this.userId,
  });

  /// Convert to Map compatible with MonthlyInsight.fromJson()
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'insight_type': insightType,
      'title': title,
      'description': description,
      'calculated_impact': calculatedImpact,
      'icon': icon,
      'accent_color': accentColor,
      'generated_at': generatedAt.toIso8601String(),
      'user_id': userId,
    };
  }

  /// Create from MonthlyInsight.toJson() output
  factory HiveMonthlyInsight.fromMap(Map<String, dynamic> map) {
    return HiveMonthlyInsight(
      id: map['id'] as String,
      insightType: map['insight_type'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      calculatedImpact: (map['calculated_impact'] as num).toDouble(),
      icon: map['icon'] as String,
      accentColor: map['accent_color'] as String,
      generatedAt: DateTime.parse(map['generated_at'] as String),
      userId: map['user_id'] as String,
    );
  }
}
