// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AssetModelImpl _$$AssetModelImplFromJson(Map<String, dynamic> json) =>
    _$AssetModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      type: $enumDecode(_$AssetTypeEnumMap, json['type']),
      purchasePrice: (json['purchase_price'] as num).toDouble(),
      purchaseDate: DateTime.parse(json['purchase_date'] as String),
      lifespanMonths: (json['lifespan_months'] as num?)?.toInt() ?? 0,
      quantity: (json['quantity'] as num?)?.toDouble() ?? 0,
      currentMarketValue:
          (json['current_market_value'] as num?)?.toDouble() ?? 0,
      lastValueUpdate: json['last_value_update'] == null
          ? null
          : DateTime.parse(json['last_value_update'] as String),
      notes: json['notes'] as String?,
      imageUrl: json['image_url'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$AssetModelImplToJson(_$AssetModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'type': instance.type.toJson(),
      'purchase_price': instance.purchasePrice,
      'purchase_date': instance.purchaseDate.toIso8601String(),
      'lifespan_months': instance.lifespanMonths,
      'quantity': instance.quantity,
      'current_market_value': instance.currentMarketValue,
      'last_value_update': instance.lastValueUpdate?.toIso8601String(),
      'notes': instance.notes,
      'image_url': instance.imageUrl,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

const _$AssetTypeEnumMap = {
  AssetType.hardware: 'hardware',
  AssetType.gold: 'gold',
  AssetType.realEstate: 'real_estate',
  AssetType.other: 'other',
  AssetType.unknown: 'unknown',
};
