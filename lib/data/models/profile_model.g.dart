// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileModelImpl _$$ProfileModelImplFromJson(Map<String, dynamic> json) =>
    _$ProfileModelImpl(
      id: json['id'] as String,
      fullName: json['full_name'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      salary: (json['salary'] as num?)?.toDouble() ?? 0,
      salaryDate: (json['salary_date'] as num?)?.toInt() ?? 1,
      monthlyLimit: (json['monthly_limit'] as num?)?.toDouble() ?? 0,
      defaultCurrency: json['default_currency'] as String? ?? 'EGP',
      financeScore: (json['finance_score'] as num?)?.toInt() ?? 0,
      streakDays: (json['streak_days'] as num?)?.toInt() ?? 0,
      lastStreakDate: json['last_streak_date'] == null
          ? null
          : DateTime.parse(json['last_streak_date'] as String),
      includeDepreciation: json['include_depreciation'] as bool? ?? false,
      privacyMode: json['privacy_mode'] as bool? ?? false,
      onboardingDone: json['onboarding_done'] as bool? ?? false,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$ProfileModelImplToJson(_$ProfileModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'avatar_url': instance.avatarUrl,
      'salary': instance.salary,
      'salary_date': instance.salaryDate,
      'monthly_limit': instance.monthlyLimit,
      'default_currency': instance.defaultCurrency,
      'finance_score': instance.financeScore,
      'streak_days': instance.streakDays,
      'last_streak_date': instance.lastStreakDate?.toIso8601String(),
      'include_depreciation': instance.includeDepreciation,
      'privacy_mode': instance.privacyMode,
      'onboarding_done': instance.onboardingDone,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
