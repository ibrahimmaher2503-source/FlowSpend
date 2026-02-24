// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'installment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InstallmentModelImpl _$$InstallmentModelImplFromJson(
        Map<String, dynamic> json) =>
    _$InstallmentModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      totalAmount: (json['total_amount'] as num).toDouble(),
      paidAmount: (json['paid_amount'] as num?)?.toDouble() ?? 0,
      monthlyInstallment: (json['monthly_installment'] as num).toDouble(),
      totalInstallments: (json['total_installments'] as num).toInt(),
      paidInstallments: (json['paid_installments'] as num?)?.toInt() ?? 0,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      dayOfMonth: (json['day_of_month'] as num?)?.toInt() ?? 1,
      provider:
          $enumDecodeNullable(_$InstallmentProviderEnumMap, json['provider']) ??
              InstallmentProvider.other,
      walletId: json['wallet_id'] as String?,
      reminderDays: (json['reminder_days'] as num?)?.toInt() ?? 3,
      isCompleted: json['is_completed'] as bool? ?? false,
      notes: json['notes'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$InstallmentModelImplToJson(
        _$InstallmentModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'total_amount': instance.totalAmount,
      'paid_amount': instance.paidAmount,
      'monthly_installment': instance.monthlyInstallment,
      'total_installments': instance.totalInstallments,
      'paid_installments': instance.paidInstallments,
      'start_date': instance.startDate.toIso8601String(),
      'end_date': instance.endDate.toIso8601String(),
      'day_of_month': instance.dayOfMonth,
      'provider': instance.provider.toJson(),
      'wallet_id': instance.walletId,
      'reminder_days': instance.reminderDays,
      'is_completed': instance.isCompleted,
      'notes': instance.notes,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

const _$InstallmentProviderEnumMap = {
  InstallmentProvider.valu: 'valu',
  InstallmentProvider.aman: 'aman',
  InstallmentProvider.bank: 'bank',
  InstallmentProvider.other: 'other',
  InstallmentProvider.unknown: 'unknown',
};
