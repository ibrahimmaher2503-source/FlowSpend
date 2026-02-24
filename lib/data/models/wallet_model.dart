import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/enums/wallet_type.dart';

part 'wallet_model.freezed.dart';
part 'wallet_model.g.dart';

@freezed
class WalletModel with _$WalletModel {
  const factory WalletModel({
    required String id,
    required String userId,
    required String name,
    String? nameAr,
    @Default(0) double balance,
    required WalletType type,
    String? icon,
    String? color,
    @Default(false) bool isHidden,
    @Default(true) bool isActive,
    @Default(0) int sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _WalletModel;

  factory WalletModel.fromJson(Map<String, dynamic> json) =>
      _$WalletModelFromJson(json);

  factory WalletModel.fromMap(Map<String, dynamic> map) =>
      WalletModel.fromJson(map);
}
