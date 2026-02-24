// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recurring_transaction_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RecurringTransactionModel _$RecurringTransactionModelFromJson(
    Map<String, dynamic> json) {
  return _RecurringTransactionModel.fromJson(json);
}

/// @nodoc
mixin _$RecurringTransactionModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String? get walletId => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  TransactionType get type => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  FrequencyType get frequency => throw _privateConstructorUsedError;
  int? get dayOfMonth => throw _privateConstructorUsedError;
  DateTime get nextDate => throw _privateConstructorUsedError;
  DateTime? get lastRunDate => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  bool get autoAdd => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RecurringTransactionModelCopyWith<RecurringTransactionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecurringTransactionModelCopyWith<$Res> {
  factory $RecurringTransactionModelCopyWith(RecurringTransactionModel value,
          $Res Function(RecurringTransactionModel) then) =
      _$RecurringTransactionModelCopyWithImpl<$Res, RecurringTransactionModel>;
  @useResult
  $Res call(
      {String id,
      String userId,
      String? walletId,
      String? categoryId,
      double amount,
      TransactionType type,
      String? description,
      FrequencyType frequency,
      int? dayOfMonth,
      DateTime nextDate,
      DateTime? lastRunDate,
      bool isActive,
      bool autoAdd,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$RecurringTransactionModelCopyWithImpl<$Res,
        $Val extends RecurringTransactionModel>
    implements $RecurringTransactionModelCopyWith<$Res> {
  _$RecurringTransactionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? walletId = freezed,
    Object? categoryId = freezed,
    Object? amount = null,
    Object? type = null,
    Object? description = freezed,
    Object? frequency = null,
    Object? dayOfMonth = freezed,
    Object? nextDate = null,
    Object? lastRunDate = freezed,
    Object? isActive = null,
    Object? autoAdd = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
      walletId: freezed == walletId
          ? _value.walletId
          : walletId // ignore: cast_nullable_to_non_nullable
              as String?,
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as TransactionType,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      frequency: null == frequency
          ? _value.frequency
          : frequency // ignore: cast_nullable_to_non_nullable
              as FrequencyType,
      dayOfMonth: freezed == dayOfMonth
          ? _value.dayOfMonth
          : dayOfMonth // ignore: cast_nullable_to_non_nullable
              as int?,
      nextDate: null == nextDate
          ? _value.nextDate
          : nextDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastRunDate: freezed == lastRunDate
          ? _value.lastRunDate
          : lastRunDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      autoAdd: null == autoAdd
          ? _value.autoAdd
          : autoAdd // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecurringTransactionModelImplCopyWith<$Res>
    implements $RecurringTransactionModelCopyWith<$Res> {
  factory _$$RecurringTransactionModelImplCopyWith(
          _$RecurringTransactionModelImpl value,
          $Res Function(_$RecurringTransactionModelImpl) then) =
      __$$RecurringTransactionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String? walletId,
      String? categoryId,
      double amount,
      TransactionType type,
      String? description,
      FrequencyType frequency,
      int? dayOfMonth,
      DateTime nextDate,
      DateTime? lastRunDate,
      bool isActive,
      bool autoAdd,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$RecurringTransactionModelImplCopyWithImpl<$Res>
    extends _$RecurringTransactionModelCopyWithImpl<$Res,
        _$RecurringTransactionModelImpl>
    implements _$$RecurringTransactionModelImplCopyWith<$Res> {
  __$$RecurringTransactionModelImplCopyWithImpl(
      _$RecurringTransactionModelImpl _value,
      $Res Function(_$RecurringTransactionModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? walletId = freezed,
    Object? categoryId = freezed,
    Object? amount = null,
    Object? type = null,
    Object? description = freezed,
    Object? frequency = null,
    Object? dayOfMonth = freezed,
    Object? nextDate = null,
    Object? lastRunDate = freezed,
    Object? isActive = null,
    Object? autoAdd = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$RecurringTransactionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      walletId: freezed == walletId
          ? _value.walletId
          : walletId // ignore: cast_nullable_to_non_nullable
              as String?,
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String?,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as TransactionType,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      frequency: null == frequency
          ? _value.frequency
          : frequency // ignore: cast_nullable_to_non_nullable
              as FrequencyType,
      dayOfMonth: freezed == dayOfMonth
          ? _value.dayOfMonth
          : dayOfMonth // ignore: cast_nullable_to_non_nullable
              as int?,
      nextDate: null == nextDate
          ? _value.nextDate
          : nextDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastRunDate: freezed == lastRunDate
          ? _value.lastRunDate
          : lastRunDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      autoAdd: null == autoAdd
          ? _value.autoAdd
          : autoAdd // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RecurringTransactionModelImpl implements _RecurringTransactionModel {
  const _$RecurringTransactionModelImpl(
      {required this.id,
      required this.userId,
      this.walletId,
      this.categoryId,
      required this.amount,
      required this.type,
      this.description,
      required this.frequency,
      this.dayOfMonth,
      required this.nextDate,
      this.lastRunDate,
      this.isActive = true,
      this.autoAdd = false,
      this.createdAt,
      this.updatedAt});

  factory _$RecurringTransactionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecurringTransactionModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String? walletId;
  @override
  final String? categoryId;
  @override
  final double amount;
  @override
  final TransactionType type;
  @override
  final String? description;
  @override
  final FrequencyType frequency;
  @override
  final int? dayOfMonth;
  @override
  final DateTime nextDate;
  @override
  final DateTime? lastRunDate;
  @override
  @JsonKey()
  final bool isActive;
  @override
  @JsonKey()
  final bool autoAdd;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'RecurringTransactionModel(id: $id, userId: $userId, walletId: $walletId, categoryId: $categoryId, amount: $amount, type: $type, description: $description, frequency: $frequency, dayOfMonth: $dayOfMonth, nextDate: $nextDate, lastRunDate: $lastRunDate, isActive: $isActive, autoAdd: $autoAdd, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecurringTransactionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.walletId, walletId) ||
                other.walletId == walletId) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.frequency, frequency) ||
                other.frequency == frequency) &&
            (identical(other.dayOfMonth, dayOfMonth) ||
                other.dayOfMonth == dayOfMonth) &&
            (identical(other.nextDate, nextDate) ||
                other.nextDate == nextDate) &&
            (identical(other.lastRunDate, lastRunDate) ||
                other.lastRunDate == lastRunDate) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.autoAdd, autoAdd) || other.autoAdd == autoAdd) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      walletId,
      categoryId,
      amount,
      type,
      description,
      frequency,
      dayOfMonth,
      nextDate,
      lastRunDate,
      isActive,
      autoAdd,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RecurringTransactionModelImplCopyWith<_$RecurringTransactionModelImpl>
      get copyWith => __$$RecurringTransactionModelImplCopyWithImpl<
          _$RecurringTransactionModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecurringTransactionModelImplToJson(
      this,
    );
  }
}

abstract class _RecurringTransactionModel implements RecurringTransactionModel {
  const factory _RecurringTransactionModel(
      {required final String id,
      required final String userId,
      final String? walletId,
      final String? categoryId,
      required final double amount,
      required final TransactionType type,
      final String? description,
      required final FrequencyType frequency,
      final int? dayOfMonth,
      required final DateTime nextDate,
      final DateTime? lastRunDate,
      final bool isActive,
      final bool autoAdd,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$RecurringTransactionModelImpl;

  factory _RecurringTransactionModel.fromJson(Map<String, dynamic> json) =
      _$RecurringTransactionModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String? get walletId;
  @override
  String? get categoryId;
  @override
  double get amount;
  @override
  TransactionType get type;
  @override
  String? get description;
  @override
  FrequencyType get frequency;
  @override
  int? get dayOfMonth;
  @override
  DateTime get nextDate;
  @override
  DateTime? get lastRunDate;
  @override
  bool get isActive;
  @override
  bool get autoAdd;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$RecurringTransactionModelImplCopyWith<_$RecurringTransactionModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
