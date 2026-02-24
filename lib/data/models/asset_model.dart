import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/enums/asset_type.dart';

part 'asset_model.freezed.dart';
part 'asset_model.g.dart';

@freezed
class AssetModel with _$AssetModel {
  const factory AssetModel({
    required String id,
    required String userId,
    required String name,
    required AssetType type,
    required double purchasePrice,
    required DateTime purchaseDate,
    @Default(0) int lifespanMonths,
    @Default(0) double quantity,
    @Default(0) double currentMarketValue,
    DateTime? lastValueUpdate,
    String? notes,
    String? imageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AssetModel;

  factory AssetModel.fromJson(Map<String, dynamic> json) =>
      _$AssetModelFromJson(json);

  factory AssetModel.fromMap(Map<String, dynamic> map) =>
      AssetModel.fromJson(map);
}
