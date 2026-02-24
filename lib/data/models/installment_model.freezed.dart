// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'installment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

InstallmentModel _$InstallmentModelFromJson(Map<String, dynamic> json) {
  return _InstallmentModel.fromJson(json);
}

/// @nodoc
mixin _$InstallmentModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get totalAmount => throw _privateConstructorUsedError;
  double get paidAmount => throw _privateConstructorUsedError;
  double get monthlyInstallment => throw _privateConstructorUsedError;
  int get totalInstallments => throw _privateConstructorUsedError;
  int get paidInstallments => throw _privateConstructorUsedError;
  DateTime get startDate => throw _privateConstructorUsedError;
  DateTime get endDate => throw _privateConstructorUsedError;
  int get dayOfMonth => throw _privateConstructorUsedError;
  InstallmentProvider get provider => throw _privateConstructorUsedError;
  String? get walletId => throw _privateConstructorUsedError;
  int get reminderDays => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $InstallmentModelCopyWith<InstallmentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InstallmentModelCopyWith<$Res> {
  factory $InstallmentModelCopyWith(
          InstallmentModel value, $Res Function(InstallmentModel) then) =
      _$InstallmentModelCopyWithImpl<$Res, InstallmentModel>;
  @useResult
  $Res call(
      {String id,
      String userId,
      String name,
      double totalAmount,
      double paidAmount,
      double monthlyInstallment,
      int totalInstallments,
      int paidInstallments,
      DateTime startDate,
      DateTime endDate,
      int dayOfMonth,
      InstallmentProvider provider,
      String? walletId,
      int reminderDays,
      bool isCompleted,
      String? notes,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$InstallmentModelCopyWithImpl<$Res, $Val extends InstallmentModel>
    implements $InstallmentModelCopyWith<$Res> {
  _$InstallmentModelCopyWithImpl(this._value, this._then);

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
    Object? totalAmount = null,
    Object? paidAmount = null,
    Object? monthlyInstallment = null,
    Object? totalInstallments = null,
    Object? paidInstallments = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? dayOfMonth = null,
    Object? provider = null,
    Object? walletId = freezed,
    Object? reminderDays = null,
    Object? isCompleted = null,
    Object? notes = freezed,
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
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      paidAmount: null == paidAmount
          ? _value.paidAmount
          : paidAmount // ignore: cast_nullable_to_non_nullable
              as double,
      monthlyInstallment: null == monthlyInstallment
          ? _value.monthlyInstallment
          : monthlyInstallment // ignore: cast_nullable_to_non_nullable
              as double,
      totalInstallments: null == totalInstallments
          ? _value.totalInstallments
          : totalInstallments // ignore: cast_nullable_to_non_nullable
              as int,
      paidInstallments: null == paidInstallments
          ? _value.paidInstallments
          : paidInstallments // ignore: cast_nullable_to_non_nullable
              as int,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      dayOfMonth: null == dayOfMonth
          ? _value.dayOfMonth
          : dayOfMonth // ignore: cast_nullable_to_non_nullable
              as int,
      provider: null == provider
          ? _value.provider
          : provider // ignore: cast_nullable_to_non_nullable
              as InstallmentProvider,
      walletId: freezed == walletId
          ? _value.walletId
          : walletId // ignore: cast_nullable_to_non_nullable
              as String?,
      reminderDays: null == reminderDays
          ? _value.reminderDays
          : reminderDays // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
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
abstract class _$$InstallmentModelImplCopyWith<$Res>
    implements $InstallmentModelCopyWith<$Res> {
  factory _$$InstallmentModelImplCopyWith(_$InstallmentModelImpl value,
          $Res Function(_$InstallmentModelImpl) then) =
      __$$InstallmentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String name,
      double totalAmount,
      double paidAmount,
      double monthlyInstallment,
      int totalInstallments,
      int paidInstallments,
      DateTime startDate,
      DateTime endDate,
      int dayOfMonth,
      InstallmentProvider provider,
      String? walletId,
      int reminderDays,
      bool isCompleted,
      String? notes,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$InstallmentModelImplCopyWithImpl<$Res>
    extends _$InstallmentModelCopyWithImpl<$Res, _$InstallmentModelImpl>
    implements _$$InstallmentModelImplCopyWith<$Res> {
  __$$InstallmentModelImplCopyWithImpl(_$InstallmentModelImpl _value,
      $Res Function(_$InstallmentModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? totalAmount = null,
    Object? paidAmount = null,
    Object? monthlyInstallment = null,
    Object? totalInstallments = null,
    Object? paidInstallments = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? dayOfMonth = null,
    Object? provider = null,
    Object? walletId = freezed,
    Object? reminderDays = null,
    Object? isCompleted = null,
    Object? notes = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$InstallmentModelImpl(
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
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      paidAmount: null == paidAmount
          ? _value.paidAmount
          : paidAmount // ignore: cast_nullable_to_non_nullable
              as double,
      monthlyInstallment: null == monthlyInstallment
          ? _value.monthlyInstallment
          : monthlyInstallment // ignore: cast_nullable_to_non_nullable
              as double,
      totalInstallments: null == totalInstallments
          ? _value.totalInstallments
          : totalInstallments // ignore: cast_nullable_to_non_nullable
              as int,
      paidInstallments: null == paidInstallments
          ? _value.paidInstallments
          : paidInstallments // ignore: cast_nullable_to_non_nullable
              as int,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      dayOfMonth: null == dayOfMonth
          ? _value.dayOfMonth
          : dayOfMonth // ignore: cast_nullable_to_non_nullable
              as int,
      provider: null == provider
          ? _value.provider
          : provider // ignore: cast_nullable_to_non_nullable
              as InstallmentProvider,
      walletId: freezed == walletId
          ? _value.walletId
          : walletId // ignore: cast_nullable_to_non_nullable
              as String?,
      reminderDays: null == reminderDays
          ? _value.reminderDays
          : reminderDays // ignore: cast_nullable_to_non_nullable
              as int,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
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
class _$InstallmentModelImpl implements _InstallmentModel {
  const _$InstallmentModelImpl(
      {required this.id,
      required this.userId,
      required this.name,
      required this.totalAmount,
      this.paidAmount = 0,
      required this.monthlyInstallment,
      required this.totalInstallments,
      this.paidInstallments = 0,
      required this.startDate,
      required this.endDate,
      this.dayOfMonth = 1,
      this.provider = InstallmentProvider.other,
      this.walletId,
      this.reminderDays = 3,
      this.isCompleted = false,
      this.notes,
      this.createdAt,
      this.updatedAt});

  factory _$InstallmentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InstallmentModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String name;
  @override
  final double totalAmount;
  @override
  @JsonKey()
  final double paidAmount;
  @override
  final double monthlyInstallment;
  @override
  final int totalInstallments;
  @override
  @JsonKey()
  final int paidInstallments;
  @override
  final DateTime startDate;
  @override
  final DateTime endDate;
  @override
  @JsonKey()
  final int dayOfMonth;
  @override
  @JsonKey()
  final InstallmentProvider provider;
  @override
  final String? walletId;
  @override
  @JsonKey()
  final int reminderDays;
  @override
  @JsonKey()
  final bool isCompleted;
  @override
  final String? notes;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'InstallmentModel(id: $id, userId: $userId, name: $name, totalAmount: $totalAmount, paidAmount: $paidAmount, monthlyInstallment: $monthlyInstallment, totalInstallments: $totalInstallments, paidInstallments: $paidInstallments, startDate: $startDate, endDate: $endDate, dayOfMonth: $dayOfMonth, provider: $provider, walletId: $walletId, reminderDays: $reminderDays, isCompleted: $isCompleted, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InstallmentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.paidAmount, paidAmount) ||
                other.paidAmount == paidAmount) &&
            (identical(other.monthlyInstallment, monthlyInstallment) ||
                other.monthlyInstallment == monthlyInstallment) &&
            (identical(other.totalInstallments, totalInstallments) ||
                other.totalInstallments == totalInstallments) &&
            (identical(other.paidInstallments, paidInstallments) ||
                other.paidInstallments == paidInstallments) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.dayOfMonth, dayOfMonth) ||
                other.dayOfMonth == dayOfMonth) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.walletId, walletId) ||
                other.walletId == walletId) &&
            (identical(other.reminderDays, reminderDays) ||
                other.reminderDays == reminderDays) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.notes, notes) || other.notes == notes) &&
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
      name,
      totalAmount,
      paidAmount,
      monthlyInstallment,
      totalInstallments,
      paidInstallments,
      startDate,
      endDate,
      dayOfMonth,
      provider,
      walletId,
      reminderDays,
      isCompleted,
      notes,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InstallmentModelImplCopyWith<_$InstallmentModelImpl> get copyWith =>
      __$$InstallmentModelImplCopyWithImpl<_$InstallmentModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InstallmentModelImplToJson(
      this,
    );
  }
}

abstract class _InstallmentModel implements InstallmentModel {
  const factory _InstallmentModel(
      {required final String id,
      required final String userId,
      required final String name,
      required final double totalAmount,
      final double paidAmount,
      required final double monthlyInstallment,
      required final int totalInstallments,
      final int paidInstallments,
      required final DateTime startDate,
      required final DateTime endDate,
      final int dayOfMonth,
      final InstallmentProvider provider,
      final String? walletId,
      final int reminderDays,
      final bool isCompleted,
      final String? notes,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$InstallmentModelImpl;

  factory _InstallmentModel.fromJson(Map<String, dynamic> json) =
      _$InstallmentModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get name;
  @override
  double get totalAmount;
  @override
  double get paidAmount;
  @override
  double get monthlyInstallment;
  @override
  int get totalInstallments;
  @override
  int get paidInstallments;
  @override
  DateTime get startDate;
  @override
  DateTime get endDate;
  @override
  int get dayOfMonth;
  @override
  InstallmentProvider get provider;
  @override
  String? get walletId;
  @override
  int get reminderDays;
  @override
  bool get isCompleted;
  @override
  String? get notes;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$InstallmentModelImplCopyWith<_$InstallmentModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
