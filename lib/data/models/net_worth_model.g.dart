// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'net_worth_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NetWorthModelImpl _$$NetWorthModelImplFromJson(Map<String, dynamic> json) =>
    _$NetWorthModelImpl(
      cashTotal: (json['cash_total'] as num?)?.toDouble() ?? 0.0,
      assetTotal: (json['asset_total'] as num?)?.toDouble() ?? 0.0,
      savingsTotal: (json['savings_total'] as num?)?.toDouble() ?? 0.0,
      remainingDebt: (json['remaining_debt'] as num?)?.toDouble() ?? 0.0,
      netWorth: (json['net_worth'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$$NetWorthModelImplToJson(_$NetWorthModelImpl instance) =>
    <String, dynamic>{
      'cash_total': instance.cashTotal,
      'asset_total': instance.assetTotal,
      'savings_total': instance.savingsTotal,
      'remaining_debt': instance.remainingDebt,
      'net_worth': instance.netWorth,
    };
