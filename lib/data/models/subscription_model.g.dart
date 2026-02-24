// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionModelImpl _$$SubscriptionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      categoryId: json['category_id'] as String?,
      name: json['name'] as String,
      logoUrl: json['logo_url'] as String?,
      cost: (json['cost'] as num).toDouble(),
      billingCycle: $enumDecode(_$BillingCycleEnumMap, json['billing_cycle']),
      nextRenewalDate: DateTime.parse(json['next_renewal_date'] as String),
      reminderDays: (json['reminder_days'] as num?)?.toInt() ?? 3,
      lastUsedDate: json['last_used_date'] == null
          ? null
          : DateTime.parse(json['last_used_date'] as String),
      isActive: json['is_active'] as bool? ?? true,
      notes: json['notes'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$SubscriptionModelImplToJson(
        _$SubscriptionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'category_id': instance.categoryId,
      'name': instance.name,
      'logo_url': instance.logoUrl,
      'cost': instance.cost,
      'billing_cycle': instance.billingCycle.toJson(),
      'next_renewal_date': instance.nextRenewalDate.toIso8601String(),
      'reminder_days': instance.reminderDays,
      'last_used_date': instance.lastUsedDate?.toIso8601String(),
      'is_active': instance.isActive,
      'notes': instance.notes,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

const _$BillingCycleEnumMap = {
  BillingCycle.monthly: 'monthly',
  BillingCycle.yearly: 'yearly',
  BillingCycle.unknown: 'unknown',
};
