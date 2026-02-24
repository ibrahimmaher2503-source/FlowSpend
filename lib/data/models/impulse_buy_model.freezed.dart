// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'impulse_buy_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ImpulseBuyModel _$ImpulseBuyModelFromJson(Map<String, dynamic> json) {
  return _ImpulseBuyModel.fromJson(json);
}

/// @nodoc
mixin _$ImpulseBuyModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double? get estimatedPrice => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;
  DateTime get addedAt => throw _privateConstructorUsedError;
  DateTime? get decisionDate => throw _privateConstructorUsedError;
  ImpulseDecision get decision => throw _privateConstructorUsedError;
  DateTime? get decidedAt => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ImpulseBuyModelCopyWith<ImpulseBuyModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImpulseBuyModelCopyWith<$Res> {
  factory $ImpulseBuyModelCopyWith(
          ImpulseBuyModel value, $Res Function(ImpulseBuyModel) then) =
      _$ImpulseBuyModelCopyWithImpl<$Res, ImpulseBuyModel>;
  @useResult
  $Res call(
      {String id,
      String userId,
      String name,
      double? estimatedPrice,
      String? url,
      String? imageUrl,
      String? reason,
      DateTime addedAt,
      DateTime? decisionDate,
      ImpulseDecision decision,
      DateTime? decidedAt,
      DateTime? createdAt});
}

/// @nodoc
class _$ImpulseBuyModelCopyWithImpl<$Res, $Val extends ImpulseBuyModel>
    implements $ImpulseBuyModelCopyWith<$Res> {
  _$ImpulseBuyModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? estimatedPrice = freezed,
    Object? url = freezed,
    Object? imageUrl = freezed,
    Object? reason = freezed,
    Object? addedAt = null,
    Object? decisionDate = freezed,
    Object? decision = null,
    Object? decidedAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedPrice: freezed == estimatedPrice
          ? _value.estimatedPrice
          : estimatedPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      addedAt: null == addedAt
          ? _value.addedAt
          : addedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      decisionDate: freezed == decisionDate
          ? _value.decisionDate
          : decisionDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      decision: null == decision
          ? _value.decision
          : decision // ignore: cast_nullable_to_non_nullable
              as ImpulseDecision,
      decidedAt: freezed == decidedAt
          ? _value.decidedAt
          : decidedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ImpulseBuyModelImplCopyWith<$Res>
    implements $ImpulseBuyModelCopyWith<$Res> {
  factory _$$ImpulseBuyModelImplCopyWith(_$ImpulseBuyModelImpl value,
          $Res Function(_$ImpulseBuyModelImpl) then) =
      __$$ImpulseBuyModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String name,
      double? estimatedPrice,
      String? url,
      String? imageUrl,
      String? reason,
      DateTime addedAt,
      DateTime? decisionDate,
      ImpulseDecision decision,
      DateTime? decidedAt,
      DateTime? createdAt});
}

/// @nodoc
class __$$ImpulseBuyModelImplCopyWithImpl<$Res>
    extends _$ImpulseBuyModelCopyWithImpl<$Res, _$ImpulseBuyModelImpl>
    implements _$$ImpulseBuyModelImplCopyWith<$Res> {
  __$$ImpulseBuyModelImplCopyWithImpl(
      _$ImpulseBuyModelImpl _value, $Res Function(_$ImpulseBuyModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? estimatedPrice = freezed,
    Object? url = freezed,
    Object? imageUrl = freezed,
    Object? reason = freezed,
    Object? addedAt = null,
    Object? decisionDate = freezed,
    Object? decision = null,
    Object? decidedAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$ImpulseBuyModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedPrice: freezed == estimatedPrice
          ? _value.estimatedPrice
          : estimatedPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      url: freezed == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      addedAt: null == addedAt
          ? _value.addedAt
          : addedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      decisionDate: freezed == decisionDate
          ? _value.decisionDate
          : decisionDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      decision: null == decision
          ? _value.decision
          : decision // ignore: cast_nullable_to_non_nullable
              as ImpulseDecision,
      decidedAt: freezed == decidedAt
          ? _value.decidedAt
          : decidedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ImpulseBuyModelImpl implements _ImpulseBuyModel {
  const _$ImpulseBuyModelImpl(
      {required this.id,
      required this.userId,
      required this.name,
      this.estimatedPrice,
      this.url,
      this.imageUrl,
      this.reason,
      required this.addedAt,
      this.decisionDate,
      this.decision = ImpulseDecision.pending,
      this.decidedAt,
      this.createdAt});

  factory _$ImpulseBuyModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImpulseBuyModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String name;
  @override
  final double? estimatedPrice;
  @override
  final String? url;
  @override
  final String? imageUrl;
  @override
  final String? reason;
  @override
  final DateTime addedAt;
  @override
  final DateTime? decisionDate;
  @override
  @JsonKey()
  final ImpulseDecision decision;
  @override
  final DateTime? decidedAt;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'ImpulseBuyModel(id: $id, userId: $userId, name: $name, estimatedPrice: $estimatedPrice, url: $url, imageUrl: $imageUrl, reason: $reason, addedAt: $addedAt, decisionDate: $decisionDate, decision: $decision, decidedAt: $decidedAt, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImpulseBuyModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.estimatedPrice, estimatedPrice) ||
                other.estimatedPrice == estimatedPrice) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.addedAt, addedAt) || other.addedAt == addedAt) &&
            (identical(other.decisionDate, decisionDate) ||
                other.decisionDate == decisionDate) &&
            (identical(other.decision, decision) ||
                other.decision == decision) &&
            (identical(other.decidedAt, decidedAt) ||
                other.decidedAt == decidedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      name,
      estimatedPrice,
      url,
      imageUrl,
      reason,
      addedAt,
      decisionDate,
      decision,
      decidedAt,
      createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ImpulseBuyModelImplCopyWith<_$ImpulseBuyModelImpl> get copyWith =>
      __$$ImpulseBuyModelImplCopyWithImpl<_$ImpulseBuyModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ImpulseBuyModelImplToJson(
      this,
    );
  }
}

abstract class _ImpulseBuyModel implements ImpulseBuyModel {
  const factory _ImpulseBuyModel(
      {required final String id,
      required final String userId,
      required final String name,
      final double? estimatedPrice,
      final String? url,
      final String? imageUrl,
      final String? reason,
      required final DateTime addedAt,
      final DateTime? decisionDate,
      final ImpulseDecision decision,
      final DateTime? decidedAt,
      final DateTime? createdAt}) = _$ImpulseBuyModelImpl;

  factory _ImpulseBuyModel.fromJson(Map<String, dynamic> json) =
      _$ImpulseBuyModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get name;
  @override
  double? get estimatedPrice;
  @override
  String? get url;
  @override
  String? get imageUrl;
  @override
  String? get reason;
  @override
  DateTime get addedAt;
  @override
  DateTime? get decisionDate;
  @override
  ImpulseDecision get decision;
  @override
  DateTime? get decidedAt;
  @override
  DateTime? get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$ImpulseBuyModelImplCopyWith<_$ImpulseBuyModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
