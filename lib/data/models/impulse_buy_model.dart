import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/enums/impulse_decision.dart';

part 'impulse_buy_model.freezed.dart';
part 'impulse_buy_model.g.dart';

@freezed
class ImpulseBuyModel with _$ImpulseBuyModel {
  const factory ImpulseBuyModel({
    required String id,
    required String userId,
    required String name,
    double? estimatedPrice,
    String? url,
    String? imageUrl,
    String? reason,
    required DateTime addedAt,
    DateTime? decisionDate,
    @Default(ImpulseDecision.pending) ImpulseDecision decision,
    DateTime? decidedAt,
    DateTime? createdAt,
  }) = _ImpulseBuyModel;

  factory ImpulseBuyModel.fromJson(Map<String, dynamic> json) =>
      _$ImpulseBuyModelFromJson(json);

  factory ImpulseBuyModel.fromMap(Map<String, dynamic> map) =>
      ImpulseBuyModel.fromJson(map);
}
