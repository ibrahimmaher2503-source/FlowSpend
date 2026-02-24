import 'package:freezed_annotation/freezed_annotation.dart';

part 'shopping_item_model.freezed.dart';
part 'shopping_item_model.g.dart';

@freezed
class ShoppingItemModel with _$ShoppingItemModel {
  const factory ShoppingItemModel({
    required String id,
    required String userId,
    String? categoryId,
    required String name,
    double? estimatedPrice,
    double? actualPrice,
    String? projectTag,
    @Default(0) int priority,
    @Default(false) bool isPurchased,
    DateTime? purchasedAt,
    String? walletId,
    String? notes,
    DateTime? createdAt,
  }) = _ShoppingItemModel;

  factory ShoppingItemModel.fromJson(Map<String, dynamic> json) =>
      _$ShoppingItemModelFromJson(json);

  factory ShoppingItemModel.fromMap(Map<String, dynamic> map) =>
      ShoppingItemModel.fromJson(map);
}
