import 'package:freezed_annotation/freezed_annotation.dart';

part 'net_worth_model.freezed.dart';
part 'net_worth_model.g.dart';

@freezed
class NetWorthModel with _$NetWorthModel {
  const factory NetWorthModel({
    @Default(0.0) double cashTotal,
    @Default(0.0) double assetTotal,
    @Default(0.0) double savingsTotal,
    @Default(0.0) double remainingDebt,
    @Default(0.0) double netWorth,
  }) = _NetWorthModel;

  factory NetWorthModel.fromJson(Map<String, dynamic> json) =>
      _$NetWorthModelFromJson(json);

  factory NetWorthModel.fromMap(Map<String, dynamic> map) =>
      NetWorthModel.fromJson(map);
}
