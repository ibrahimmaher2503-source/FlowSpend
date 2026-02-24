// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ShoppingItemModelImpl _$$ShoppingItemModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ShoppingItemModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      categoryId: json['category_id'] as String?,
      name: json['name'] as String,
      estimatedPrice: (json['estimated_price'] as num?)?.toDouble(),
      actualPrice: (json['actual_price'] as num?)?.toDouble(),
      projectTag: json['project_tag'] as String?,
      priority: (json['priority'] as num?)?.toInt() ?? 0,
      isPurchased: json['is_purchased'] as bool? ?? false,
      purchasedAt: json['purchased_at'] == null
          ? null
          : DateTime.parse(json['purchased_at'] as String),
      walletId: json['wallet_id'] as String?,
      notes: json['notes'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$ShoppingItemModelImplToJson(
        _$ShoppingItemModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'category_id': instance.categoryId,
      'name': instance.name,
      'estimated_price': instance.estimatedPrice,
      'actual_price': instance.actualPrice,
      'project_tag': instance.projectTag,
      'priority': instance.priority,
      'is_purchased': instance.isPurchased,
      'purchased_at': instance.purchasedAt?.toIso8601String(),
      'wallet_id': instance.walletId,
      'notes': instance.notes,
      'created_at': instance.createdAt?.toIso8601String(),
    };
