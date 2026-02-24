import 'package:freezed_annotation/freezed_annotation.dart';

part 'savings_goal_model.freezed.dart';
part 'savings_goal_model.g.dart';

@freezed
class SavingsGoalModel with _$SavingsGoalModel {
  const factory SavingsGoalModel({
    required String id,
    required String userId,
    required String name,
    String? nameAr,
    required double targetAmount,
    @Default(0) double currentAmount,
    @Default(0) double monthlyTarget,
    DateTime? deadline,
    String? imageUrl,
    String? icon,
    String? color,
    @Default(false) bool isCompleted,
    DateTime? completedAt,
    @Default(false) bool autoContribute,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _SavingsGoalModel;

  factory SavingsGoalModel.fromJson(Map<String, dynamic> json) =>
      _$SavingsGoalModelFromJson(json);

  factory SavingsGoalModel.fromMap(Map<String, dynamic> map) =>
      SavingsGoalModel.fromJson(map);
}
