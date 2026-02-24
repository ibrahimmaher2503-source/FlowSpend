// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'net_worth_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NetWorthModel _$NetWorthModelFromJson(Map<String, dynamic> json) {
  return _NetWorthModel.fromJson(json);
}

/// @nodoc
mixin _$NetWorthModel {
  double get cashTotal => throw _privateConstructorUsedError;
  double get assetTotal => throw _privateConstructorUsedError;
  double get savingsTotal => throw _privateConstructorUsedError;
  double get remainingDebt => throw _privateConstructorUsedError;
  double get netWorth => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NetWorthModelCopyWith<NetWorthModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NetWorthModelCopyWith<$Res> {
  factory $NetWorthModelCopyWith(
          NetWorthModel value, $Res Function(NetWorthModel) then) =
      _$NetWorthModelCopyWithImpl<$Res, NetWorthModel>;
  @useResult
  $Res call(
      {double cashTotal,
      double assetTotal,
      double savingsTotal,
      double remainingDebt,
      double netWorth});
}

/// @nodoc
class _$NetWorthModelCopyWithImpl<$Res, $Val extends NetWorthModel>
    implements $NetWorthModelCopyWith<$Res> {
  _$NetWorthModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cashTotal = null,
    Object? assetTotal = null,
    Object? savingsTotal = null,
    Object? remainingDebt = null,
    Object? netWorth = null,
  }) {
    return _then(_value.copyWith(
      cashTotal: null == cashTotal
          ? _value.cashTotal
          : cashTotal // ignore: cast_nullable_to_non_nullable
              as double,
      assetTotal: null == assetTotal
          ? _value.assetTotal
          : assetTotal // ignore: cast_nullable_to_non_nullable
              as double,
      savingsTotal: null == savingsTotal
          ? _value.savingsTotal
          : savingsTotal // ignore: cast_nullable_to_non_nullable
              as double,
      remainingDebt: null == remainingDebt
          ? _value.remainingDebt
          : remainingDebt // ignore: cast_nullable_to_non_nullable
              as double,
      netWorth: null == netWorth
          ? _value.netWorth
          : netWorth // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NetWorthModelImplCopyWith<$Res>
    implements $NetWorthModelCopyWith<$Res> {
  factory _$$NetWorthModelImplCopyWith(
          _$NetWorthModelImpl value, $Res Function(_$NetWorthModelImpl) then) =
      __$$NetWorthModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double cashTotal,
      double assetTotal,
      double savingsTotal,
      double remainingDebt,
      double netWorth});
}

/// @nodoc
class __$$NetWorthModelImplCopyWithImpl<$Res>
    extends _$NetWorthModelCopyWithImpl<$Res, _$NetWorthModelImpl>
    implements _$$NetWorthModelImplCopyWith<$Res> {
  __$$NetWorthModelImplCopyWithImpl(
      _$NetWorthModelImpl _value, $Res Function(_$NetWorthModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cashTotal = null,
    Object? assetTotal = null,
    Object? savingsTotal = null,
    Object? remainingDebt = null,
    Object? netWorth = null,
  }) {
    return _then(_$NetWorthModelImpl(
      cashTotal: null == cashTotal
          ? _value.cashTotal
          : cashTotal // ignore: cast_nullable_to_non_nullable
              as double,
      assetTotal: null == assetTotal
          ? _value.assetTotal
          : assetTotal // ignore: cast_nullable_to_non_nullable
              as double,
      savingsTotal: null == savingsTotal
          ? _value.savingsTotal
          : savingsTotal // ignore: cast_nullable_to_non_nullable
              as double,
      remainingDebt: null == remainingDebt
          ? _value.remainingDebt
          : remainingDebt // ignore: cast_nullable_to_non_nullable
              as double,
      netWorth: null == netWorth
          ? _value.netWorth
          : netWorth // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NetWorthModelImpl implements _NetWorthModel {
  const _$NetWorthModelImpl(
      {this.cashTotal = 0.0,
      this.assetTotal = 0.0,
      this.savingsTotal = 0.0,
      this.remainingDebt = 0.0,
      this.netWorth = 0.0});

  factory _$NetWorthModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$NetWorthModelImplFromJson(json);

  @override
  @JsonKey()
  final double cashTotal;
  @override
  @JsonKey()
  final double assetTotal;
  @override
  @JsonKey()
  final double savingsTotal;
  @override
  @JsonKey()
  final double remainingDebt;
  @override
  @JsonKey()
  final double netWorth;

  @override
  String toString() {
    return 'NetWorthModel(cashTotal: $cashTotal, assetTotal: $assetTotal, savingsTotal: $savingsTotal, remainingDebt: $remainingDebt, netWorth: $netWorth)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetWorthModelImpl &&
            (identical(other.cashTotal, cashTotal) ||
                other.cashTotal == cashTotal) &&
            (identical(other.assetTotal, assetTotal) ||
                other.assetTotal == assetTotal) &&
            (identical(other.savingsTotal, savingsTotal) ||
                other.savingsTotal == savingsTotal) &&
            (identical(other.remainingDebt, remainingDebt) ||
                other.remainingDebt == remainingDebt) &&
            (identical(other.netWorth, netWorth) ||
                other.netWorth == netWorth));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, cashTotal, assetTotal,
      savingsTotal, remainingDebt, netWorth);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NetWorthModelImplCopyWith<_$NetWorthModelImpl> get copyWith =>
      __$$NetWorthModelImplCopyWithImpl<_$NetWorthModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NetWorthModelImplToJson(
      this,
    );
  }
}

abstract class _NetWorthModel implements NetWorthModel {
  const factory _NetWorthModel(
      {final double cashTotal,
      final double assetTotal,
      final double savingsTotal,
      final double remainingDebt,
      final double netWorth}) = _$NetWorthModelImpl;

  factory _NetWorthModel.fromJson(Map<String, dynamic> json) =
      _$NetWorthModelImpl.fromJson;

  @override
  double get cashTotal;
  @override
  double get assetTotal;
  @override
  double get savingsTotal;
  @override
  double get remainingDebt;
  @override
  double get netWorth;
  @override
  @JsonKey(ignore: true)
  _$$NetWorthModelImplCopyWith<_$NetWorthModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
