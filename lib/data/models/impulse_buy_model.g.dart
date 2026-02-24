// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'impulse_buy_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ImpulseBuyModelImpl _$$ImpulseBuyModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ImpulseBuyModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      estimatedPrice: (json['estimated_price'] as num?)?.toDouble(),
      url: json['url'] as String?,
      imageUrl: json['image_url'] as String?,
      reason: json['reason'] as String?,
      addedAt: DateTime.parse(json['added_at'] as String),
      decisionDate: json['decision_date'] == null
          ? null
          : DateTime.parse(json['decision_date'] as String),
      decision:
          $enumDecodeNullable(_$ImpulseDecisionEnumMap, json['decision']) ??
              ImpulseDecision.pending,
      decidedAt: json['decided_at'] == null
          ? null
          : DateTime.parse(json['decided_at'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$ImpulseBuyModelImplToJson(
        _$ImpulseBuyModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'estimated_price': instance.estimatedPrice,
      'url': instance.url,
      'image_url': instance.imageUrl,
      'reason': instance.reason,
      'added_at': instance.addedAt.toIso8601String(),
      'decision_date': instance.decisionDate?.toIso8601String(),
      'decision': instance.decision.toJson(),
      'decided_at': instance.decidedAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
    };

const _$ImpulseDecisionEnumMap = {
  ImpulseDecision.bought: 'bought',
  ImpulseDecision.resisted: 'resisted',
  ImpulseDecision.pending: 'pending',
  ImpulseDecision.unknown: 'unknown',
};
