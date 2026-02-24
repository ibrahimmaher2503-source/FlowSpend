// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TransactionModel _$TransactionModelFromJson(Map<String, dynamic> json) {
  return _TransactionModel.fromJson(json);
}

/// @nodoc
mixin _$TransactionModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String? get walletId => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  String? get toWalletId => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  TransactionType get type => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String? get projectTag => throw _privateConstructorUsedError;
  bool get isReimbursable => throw _privateConstructorUsedError;
  DateTime? get reimbursedAt => throw _privateConstructorUsedError;
  String? get reimbursedBy => throw _privateConstructorUsedError;
  String? get subscriptionId => throw _privateConstructorUsedError;
  String? get installmentId => throw _privateConstructorUsedError;
  String? get recurringId => throw _privateConstructorUsedError;
  String? get savingsGoalId => throw _privateConstructorUsedError;
  String? get receiptUrl => throw _privateConstructorUsedError;
  double? get locationLat => throw _privateConstructorUsedError;
  double? get locationLng => throw _privateConstructorUsedError;
  String? get locationName => throw _privateConstructorUsedError;
  MoodType? get mood => throw _privateConstructorUsedError;
  TransactionSource get source => throw _privateConstructorUsedError;
  String? get rawSms => throw _privateConstructorUsedError;
  bool get isDeleted => throw _privateConstructorUsedError;
  DateTime? get deletedAt => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TransactionModelCopyWith<TransactionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TransactionModelCopyWith<$Res> {
  factory $TransactionModelCopyWith(
          TransactionModel value, $Res Function(TransactionModel) then) =
      _$TransactionModelCopyWithImpl<$Res, TransactionModel>;
  @useResult
  $Res call(
      {String id,
      String userId,
      String? walletId,
      String? categoryId,
      String? toWalletId,
      double amount,
      TransactionType type,
      String? description,
      String? note,
      DateTime date,
      String? projectTag,
      bool isReimbursable,
      DateTime? reimbursedAt,
      String? reimbursedBy,
      String? subscriptionId,
      String? installmentId,
      String? recurringId,
      String? savingsGoalId,
      String? receiptUrl,
      double? locationLat,
      double? locationLng,
      String? locationName,
      MoodType? mood,
      TransactionSource source,
      String? rawSms,
      bool isDeleted,
      DateTime? deletedAt,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$TransactionModelCopyWithImpl<$Res, $Val extends TransactionModel>
    implements $TransactionModelCopyWith<$Res> {
  _$TransactionModelCopyWithImpl(this._value, this._then);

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
    Object? toWalletId = freezed,
    Object? amount = null,
    Object? type = null,
    Object? description = freezed,
    Object? note = freezed,
    Object? date = null,
    Object? projectTag = freezed,
    Object? isReimbursable = null,
    Object? reimbursedAt = freezed,
    Object? reimbursedBy = freezed,
    Object? subscriptionId = freezed,
    Object? installmentId = freezed,
    Object? recurringId = freezed,
    Object? savingsGoalId = freezed,
    Object? receiptUrl = freezed,
    Object? locationLat = freezed,
    Object? locationLng = freezed,
    Object? locationName = freezed,
    Object? mood = freezed,
    Object? source = null,
    Object? rawSms = freezed,
    Object? isDeleted = null,
    Object? deletedAt = freezed,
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
      toWalletId: freezed == toWalletId
          ? _value.toWalletId
          : toWalletId // ignore: cast_nullable_to_non_nullable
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
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      projectTag: freezed == projectTag
          ? _value.projectTag
          : projectTag // ignore: cast_nullable_to_non_nullable
              as String?,
      isReimbursable: null == isReimbursable
          ? _value.isReimbursable
          : isReimbursable // ignore: cast_nullable_to_non_nullable
              as bool,
      reimbursedAt: freezed == reimbursedAt
          ? _value.reimbursedAt
          : reimbursedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      reimbursedBy: freezed == reimbursedBy
          ? _value.reimbursedBy
          : reimbursedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      subscriptionId: freezed == subscriptionId
          ? _value.subscriptionId
          : subscriptionId // ignore: cast_nullable_to_non_nullable
              as String?,
      installmentId: freezed == installmentId
          ? _value.installmentId
          : installmentId // ignore: cast_nullable_to_non_nullable
              as String?,
      recurringId: freezed == recurringId
          ? _value.recurringId
          : recurringId // ignore: cast_nullable_to_non_nullable
              as String?,
      savingsGoalId: freezed == savingsGoalId
          ? _value.savingsGoalId
          : savingsGoalId // ignore: cast_nullable_to_non_nullable
              as String?,
      receiptUrl: freezed == receiptUrl
          ? _value.receiptUrl
          : receiptUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      locationLat: freezed == locationLat
          ? _value.locationLat
          : locationLat // ignore: cast_nullable_to_non_nullable
              as double?,
      locationLng: freezed == locationLng
          ? _value.locationLng
          : locationLng // ignore: cast_nullable_to_non_nullable
              as double?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      mood: freezed == mood
          ? _value.mood
          : mood // ignore: cast_nullable_to_non_nullable
              as MoodType?,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as TransactionSource,
      rawSms: freezed == rawSms
          ? _value.rawSms
          : rawSms // ignore: cast_nullable_to_non_nullable
              as String?,
      isDeleted: null == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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
abstract class _$$TransactionModelImplCopyWith<$Res>
    implements $TransactionModelCopyWith<$Res> {
  factory _$$TransactionModelImplCopyWith(_$TransactionModelImpl value,
          $Res Function(_$TransactionModelImpl) then) =
      __$$TransactionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String? walletId,
      String? categoryId,
      String? toWalletId,
      double amount,
      TransactionType type,
      String? description,
      String? note,
      DateTime date,
      String? projectTag,
      bool isReimbursable,
      DateTime? reimbursedAt,
      String? reimbursedBy,
      String? subscriptionId,
      String? installmentId,
      String? recurringId,
      String? savingsGoalId,
      String? receiptUrl,
      double? locationLat,
      double? locationLng,
      String? locationName,
      MoodType? mood,
      TransactionSource source,
      String? rawSms,
      bool isDeleted,
      DateTime? deletedAt,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$TransactionModelImplCopyWithImpl<$Res>
    extends _$TransactionModelCopyWithImpl<$Res, _$TransactionModelImpl>
    implements _$$TransactionModelImplCopyWith<$Res> {
  __$$TransactionModelImplCopyWithImpl(_$TransactionModelImpl _value,
      $Res Function(_$TransactionModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? walletId = freezed,
    Object? categoryId = freezed,
    Object? toWalletId = freezed,
    Object? amount = null,
    Object? type = null,
    Object? description = freezed,
    Object? note = freezed,
    Object? date = null,
    Object? projectTag = freezed,
    Object? isReimbursable = null,
    Object? reimbursedAt = freezed,
    Object? reimbursedBy = freezed,
    Object? subscriptionId = freezed,
    Object? installmentId = freezed,
    Object? recurringId = freezed,
    Object? savingsGoalId = freezed,
    Object? receiptUrl = freezed,
    Object? locationLat = freezed,
    Object? locationLng = freezed,
    Object? locationName = freezed,
    Object? mood = freezed,
    Object? source = null,
    Object? rawSms = freezed,
    Object? isDeleted = null,
    Object? deletedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$TransactionModelImpl(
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
      toWalletId: freezed == toWalletId
          ? _value.toWalletId
          : toWalletId // ignore: cast_nullable_to_non_nullable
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
      note: freezed == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      projectTag: freezed == projectTag
          ? _value.projectTag
          : projectTag // ignore: cast_nullable_to_non_nullable
              as String?,
      isReimbursable: null == isReimbursable
          ? _value.isReimbursable
          : isReimbursable // ignore: cast_nullable_to_non_nullable
              as bool,
      reimbursedAt: freezed == reimbursedAt
          ? _value.reimbursedAt
          : reimbursedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      reimbursedBy: freezed == reimbursedBy
          ? _value.reimbursedBy
          : reimbursedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      subscriptionId: freezed == subscriptionId
          ? _value.subscriptionId
          : subscriptionId // ignore: cast_nullable_to_non_nullable
              as String?,
      installmentId: freezed == installmentId
          ? _value.installmentId
          : installmentId // ignore: cast_nullable_to_non_nullable
              as String?,
      recurringId: freezed == recurringId
          ? _value.recurringId
          : recurringId // ignore: cast_nullable_to_non_nullable
              as String?,
      savingsGoalId: freezed == savingsGoalId
          ? _value.savingsGoalId
          : savingsGoalId // ignore: cast_nullable_to_non_nullable
              as String?,
      receiptUrl: freezed == receiptUrl
          ? _value.receiptUrl
          : receiptUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      locationLat: freezed == locationLat
          ? _value.locationLat
          : locationLat // ignore: cast_nullable_to_non_nullable
              as double?,
      locationLng: freezed == locationLng
          ? _value.locationLng
          : locationLng // ignore: cast_nullable_to_non_nullable
              as double?,
      locationName: freezed == locationName
          ? _value.locationName
          : locationName // ignore: cast_nullable_to_non_nullable
              as String?,
      mood: freezed == mood
          ? _value.mood
          : mood // ignore: cast_nullable_to_non_nullable
              as MoodType?,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as TransactionSource,
      rawSms: freezed == rawSms
          ? _value.rawSms
          : rawSms // ignore: cast_nullable_to_non_nullable
              as String?,
      isDeleted: null == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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
class _$TransactionModelImpl implements _TransactionModel {
  const _$TransactionModelImpl(
      {required this.id,
      required this.userId,
      this.walletId,
      this.categoryId,
      this.toWalletId,
      required this.amount,
      required this.type,
      this.description,
      this.note,
      required this.date,
      this.projectTag,
      this.isReimbursable = false,
      this.reimbursedAt,
      this.reimbursedBy,
      this.subscriptionId,
      this.installmentId,
      this.recurringId,
      this.savingsGoalId,
      this.receiptUrl,
      this.locationLat,
      this.locationLng,
      this.locationName,
      this.mood,
      this.source = TransactionSource.manual,
      this.rawSms,
      this.isDeleted = false,
      this.deletedAt,
      this.createdAt,
      this.updatedAt});

  factory _$TransactionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TransactionModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String? walletId;
  @override
  final String? categoryId;
  @override
  final String? toWalletId;
  @override
  final double amount;
  @override
  final TransactionType type;
  @override
  final String? description;
  @override
  final String? note;
  @override
  final DateTime date;
  @override
  final String? projectTag;
  @override
  @JsonKey()
  final bool isReimbursable;
  @override
  final DateTime? reimbursedAt;
  @override
  final String? reimbursedBy;
  @override
  final String? subscriptionId;
  @override
  final String? installmentId;
  @override
  final String? recurringId;
  @override
  final String? savingsGoalId;
  @override
  final String? receiptUrl;
  @override
  final double? locationLat;
  @override
  final double? locationLng;
  @override
  final String? locationName;
  @override
  final MoodType? mood;
  @override
  @JsonKey()
  final TransactionSource source;
  @override
  final String? rawSms;
  @override
  @JsonKey()
  final bool isDeleted;
  @override
  final DateTime? deletedAt;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'TransactionModel(id: $id, userId: $userId, walletId: $walletId, categoryId: $categoryId, toWalletId: $toWalletId, amount: $amount, type: $type, description: $description, note: $note, date: $date, projectTag: $projectTag, isReimbursable: $isReimbursable, reimbursedAt: $reimbursedAt, reimbursedBy: $reimbursedBy, subscriptionId: $subscriptionId, installmentId: $installmentId, recurringId: $recurringId, savingsGoalId: $savingsGoalId, receiptUrl: $receiptUrl, locationLat: $locationLat, locationLng: $locationLng, locationName: $locationName, mood: $mood, source: $source, rawSms: $rawSms, isDeleted: $isDeleted, deletedAt: $deletedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TransactionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.walletId, walletId) ||
                other.walletId == walletId) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.toWalletId, toWalletId) ||
                other.toWalletId == toWalletId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.projectTag, projectTag) ||
                other.projectTag == projectTag) &&
            (identical(other.isReimbursable, isReimbursable) ||
                other.isReimbursable == isReimbursable) &&
            (identical(other.reimbursedAt, reimbursedAt) ||
                other.reimbursedAt == reimbursedAt) &&
            (identical(other.reimbursedBy, reimbursedBy) ||
                other.reimbursedBy == reimbursedBy) &&
            (identical(other.subscriptionId, subscriptionId) ||
                other.subscriptionId == subscriptionId) &&
            (identical(other.installmentId, installmentId) ||
                other.installmentId == installmentId) &&
            (identical(other.recurringId, recurringId) ||
                other.recurringId == recurringId) &&
            (identical(other.savingsGoalId, savingsGoalId) ||
                other.savingsGoalId == savingsGoalId) &&
            (identical(other.receiptUrl, receiptUrl) ||
                other.receiptUrl == receiptUrl) &&
            (identical(other.locationLat, locationLat) ||
                other.locationLat == locationLat) &&
            (identical(other.locationLng, locationLng) ||
                other.locationLng == locationLng) &&
            (identical(other.locationName, locationName) ||
                other.locationName == locationName) &&
            (identical(other.mood, mood) || other.mood == mood) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.rawSms, rawSms) || other.rawSms == rawSms) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        userId,
        walletId,
        categoryId,
        toWalletId,
        amount,
        type,
        description,
        note,
        date,
        projectTag,
        isReimbursable,
        reimbursedAt,
        reimbursedBy,
        subscriptionId,
        installmentId,
        recurringId,
        savingsGoalId,
        receiptUrl,
        locationLat,
        locationLng,
        locationName,
        mood,
        source,
        rawSms,
        isDeleted,
        deletedAt,
        createdAt,
        updatedAt
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TransactionModelImplCopyWith<_$TransactionModelImpl> get copyWith =>
      __$$TransactionModelImplCopyWithImpl<_$TransactionModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TransactionModelImplToJson(
      this,
    );
  }
}

abstract class _TransactionModel implements TransactionModel {
  const factory _TransactionModel(
      {required final String id,
      required final String userId,
      final String? walletId,
      final String? categoryId,
      final String? toWalletId,
      required final double amount,
      required final TransactionType type,
      final String? description,
      final String? note,
      required final DateTime date,
      final String? projectTag,
      final bool isReimbursable,
      final DateTime? reimbursedAt,
      final String? reimbursedBy,
      final String? subscriptionId,
      final String? installmentId,
      final String? recurringId,
      final String? savingsGoalId,
      final String? receiptUrl,
      final double? locationLat,
      final double? locationLng,
      final String? locationName,
      final MoodType? mood,
      final TransactionSource source,
      final String? rawSms,
      final bool isDeleted,
      final DateTime? deletedAt,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$TransactionModelImpl;

  factory _TransactionModel.fromJson(Map<String, dynamic> json) =
      _$TransactionModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String? get walletId;
  @override
  String? get categoryId;
  @override
  String? get toWalletId;
  @override
  double get amount;
  @override
  TransactionType get type;
  @override
  String? get description;
  @override
  String? get note;
  @override
  DateTime get date;
  @override
  String? get projectTag;
  @override
  bool get isReimbursable;
  @override
  DateTime? get reimbursedAt;
  @override
  String? get reimbursedBy;
  @override
  String? get subscriptionId;
  @override
  String? get installmentId;
  @override
  String? get recurringId;
  @override
  String? get savingsGoalId;
  @override
  String? get receiptUrl;
  @override
  double? get locationLat;
  @override
  double? get locationLng;
  @override
  String? get locationName;
  @override
  MoodType? get mood;
  @override
  TransactionSource get source;
  @override
  String? get rawSms;
  @override
  bool get isDeleted;
  @override
  DateTime? get deletedAt;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$TransactionModelImplCopyWith<_$TransactionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
