// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransactionModelImpl _$$TransactionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$TransactionModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      walletId: json['wallet_id'] as String?,
      categoryId: json['category_id'] as String?,
      toWalletId: json['to_wallet_id'] as String?,
      amount: (json['amount'] as num).toDouble(),
      type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
      description: json['description'] as String?,
      note: json['note'] as String?,
      date: DateTime.parse(json['date'] as String),
      projectTag: json['project_tag'] as String?,
      isReimbursable: json['is_reimbursable'] as bool? ?? false,
      reimbursedAt: json['reimbursed_at'] == null
          ? null
          : DateTime.parse(json['reimbursed_at'] as String),
      reimbursedBy: json['reimbursed_by'] as String?,
      subscriptionId: json['subscription_id'] as String?,
      installmentId: json['installment_id'] as String?,
      recurringId: json['recurring_id'] as String?,
      savingsGoalId: json['savings_goal_id'] as String?,
      receiptUrl: json['receipt_url'] as String?,
      locationLat: (json['location_lat'] as num?)?.toDouble(),
      locationLng: (json['location_lng'] as num?)?.toDouble(),
      locationName: json['location_name'] as String?,
      mood: $enumDecodeNullable(_$MoodTypeEnumMap, json['mood']),
      source: $enumDecodeNullable(_$TransactionSourceEnumMap, json['source']) ??
          TransactionSource.manual,
      rawSms: json['raw_sms'] as String?,
      isDeleted: json['is_deleted'] as bool? ?? false,
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$TransactionModelImplToJson(
        _$TransactionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'wallet_id': instance.walletId,
      'category_id': instance.categoryId,
      'to_wallet_id': instance.toWalletId,
      'amount': instance.amount,
      'type': instance.type.toJson(),
      'description': instance.description,
      'note': instance.note,
      'date': instance.date.toIso8601String(),
      'project_tag': instance.projectTag,
      'is_reimbursable': instance.isReimbursable,
      'reimbursed_at': instance.reimbursedAt?.toIso8601String(),
      'reimbursed_by': instance.reimbursedBy,
      'subscription_id': instance.subscriptionId,
      'installment_id': instance.installmentId,
      'recurring_id': instance.recurringId,
      'savings_goal_id': instance.savingsGoalId,
      'receipt_url': instance.receiptUrl,
      'location_lat': instance.locationLat,
      'location_lng': instance.locationLng,
      'location_name': instance.locationName,
      'mood': instance.mood?.toJson(),
      'source': instance.source.toJson(),
      'raw_sms': instance.rawSms,
      'is_deleted': instance.isDeleted,
      'deleted_at': instance.deletedAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

const _$TransactionTypeEnumMap = {
  TransactionType.expense: 'expense',
  TransactionType.income: 'income',
  TransactionType.transfer: 'transfer',
  TransactionType.unknown: 'unknown',
};

const _$MoodTypeEnumMap = {
  MoodType.happy: 'happy',
  MoodType.normal: 'normal',
  MoodType.stressed: 'stressed',
  MoodType.tired: 'tired',
  MoodType.unknown: 'unknown',
};

const _$TransactionSourceEnumMap = {
  TransactionSource.manual: 'manual',
  TransactionSource.sms: 'sms',
  TransactionSource.voice: 'voice',
  TransactionSource.recurring: 'recurring',
  TransactionSource.api: 'api',
  TransactionSource.ocr: 'ocr',
  TransactionSource.unknown: 'unknown',
};
