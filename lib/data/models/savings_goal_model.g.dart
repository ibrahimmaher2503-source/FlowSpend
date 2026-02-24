// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'savings_goal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SavingsGoalModelImpl _$$SavingsGoalModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SavingsGoalModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      nameAr: json['name_ar'] as String?,
      targetAmount: (json['target_amount'] as num).toDouble(),
      currentAmount: (json['current_amount'] as num?)?.toDouble() ?? 0,
      monthlyTarget: (json['monthly_target'] as num?)?.toDouble() ?? 0,
      deadline: json['deadline'] == null
          ? null
          : DateTime.parse(json['deadline'] as String),
      imageUrl: json['image_url'] as String?,
      icon: json['icon'] as String?,
      color: json['color'] as String?,
      isCompleted: json['is_completed'] as bool? ?? false,
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
      autoContribute: json['auto_contribute'] as bool? ?? false,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$SavingsGoalModelImplToJson(
        _$SavingsGoalModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'name_ar': instance.nameAr,
      'target_amount': instance.targetAmount,
      'current_amount': instance.currentAmount,
      'monthly_target': instance.monthlyTarget,
      'deadline': instance.deadline?.toIso8601String(),
      'image_url': instance.imageUrl,
      'icon': instance.icon,
      'color': instance.color,
      'is_completed': instance.isCompleted,
      'completed_at': instance.completedAt?.toIso8601String(),
      'auto_contribute': instance.autoContribute,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
