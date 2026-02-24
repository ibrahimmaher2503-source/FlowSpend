// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecurringTransactionModelImpl _$$RecurringTransactionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RecurringTransactionModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      walletId: json['wallet_id'] as String?,
      categoryId: json['category_id'] as String?,
      amount: (json['amount'] as num).toDouble(),
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      description: json['description'] as String?,
      frequency: $enumDecode(_$FrequencyTypeEnumMap, json['frequency']),
      dayOfMonth: (json['day_of_month'] as num?)?.toInt(),
      nextDate: DateTime.parse(json['next_date'] as String),
      lastRunDate: json['last_run_date'] == null
          ? null
          : DateTime.parse(json['last_run_date'] as String),
      isActive: json['is_active'] as bool? ?? true,
      autoAdd: json['auto_add'] as bool? ?? false,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$RecurringTransactionModelImplToJson(
        _$RecurringTransactionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'wallet_id': instance.walletId,
      'category_id': instance.categoryId,
      'amount': instance.amount,
      'type': instance.type.toJson(),
      'description': instance.description,
      'frequency': instance.frequency.toJson(),
      'day_of_month': instance.dayOfMonth,
      'next_date': instance.nextDate.toIso8601String(),
      'last_run_date': instance.lastRunDate?.toIso8601String(),
      'is_active': instance.isActive,
      'auto_add': instance.autoAdd,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

const _$TransactionTypeEnumMap = {
  TransactionType.expense: 'expense',
  TransactionType.income: 'income',
  TransactionType.transfer: 'transfer',
  TransactionType.unknown: 'unknown',
};

const _$FrequencyTypeEnumMap = {
  FrequencyType.daily: 'daily',
  FrequencyType.weekly: 'weekly',
  FrequencyType.monthly: 'monthly',
  FrequencyType.yearly: 'yearly',
  FrequencyType.unknown: 'unknown',
};
