// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) {
  return _ProfileModel.fromJson(json);
}

/// @nodoc
mixin _$ProfileModel {
  String get id => throw _privateConstructorUsedError;
  String? get fullName => throw _privateConstructorUsedError;
  String? get avatarUrl => throw _privateConstructorUsedError;
  double get salary => throw _privateConstructorUsedError;
  int get salaryDate => throw _privateConstructorUsedError;
  double get monthlyLimit => throw _privateConstructorUsedError;
  String get defaultCurrency => throw _privateConstructorUsedError;
  int get financeScore => throw _privateConstructorUsedError;
  int get streakDays => throw _privateConstructorUsedError;
  DateTime? get lastStreakDate => throw _privateConstructorUsedError;
  bool get includeDepreciation => throw _privateConstructorUsedError;
  bool get privacyMode => throw _privateConstructorUsedError;
  bool get onboardingDone => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfileModelCopyWith<ProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileModelCopyWith<$Res> {
  factory $ProfileModelCopyWith(
          ProfileModel value, $Res Function(ProfileModel) then) =
      _$ProfileModelCopyWithImpl<$Res, ProfileModel>;
  @useResult
  $Res call(
      {String id,
      String? fullName,
      String? avatarUrl,
      double salary,
      int salaryDate,
      double monthlyLimit,
      String defaultCurrency,
      int financeScore,
      int streakDays,
      DateTime? lastStreakDate,
      bool includeDepreciation,
      bool privacyMode,
      bool onboardingDone,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$ProfileModelCopyWithImpl<$Res, $Val extends ProfileModel>
    implements $ProfileModelCopyWith<$Res> {
  _$ProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = freezed,
    Object? avatarUrl = freezed,
    Object? salary = null,
    Object? salaryDate = null,
    Object? monthlyLimit = null,
    Object? defaultCurrency = null,
    Object? financeScore = null,
    Object? streakDays = null,
    Object? lastStreakDate = freezed,
    Object? includeDepreciation = null,
    Object? privacyMode = null,
    Object? onboardingDone = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      salary: null == salary
          ? _value.salary
          : salary // ignore: cast_nullable_to_non_nullable
              as double,
      salaryDate: null == salaryDate
          ? _value.salaryDate
          : salaryDate // ignore: cast_nullable_to_non_nullable
              as int,
      monthlyLimit: null == monthlyLimit
          ? _value.monthlyLimit
          : monthlyLimit // ignore: cast_nullable_to_non_nullable
              as double,
      defaultCurrency: null == defaultCurrency
          ? _value.defaultCurrency
          : defaultCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      financeScore: null == financeScore
          ? _value.financeScore
          : financeScore // ignore: cast_nullable_to_non_nullable
              as int,
      streakDays: null == streakDays
          ? _value.streakDays
          : streakDays // ignore: cast_nullable_to_non_nullable
              as int,
      lastStreakDate: freezed == lastStreakDate
          ? _value.lastStreakDate
          : lastStreakDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      includeDepreciation: null == includeDepreciation
          ? _value.includeDepreciation
          : includeDepreciation // ignore: cast_nullable_to_non_nullable
              as bool,
      privacyMode: null == privacyMode
          ? _value.privacyMode
          : privacyMode // ignore: cast_nullable_to_non_nullable
              as bool,
      onboardingDone: null == onboardingDone
          ? _value.onboardingDone
          : onboardingDone // ignore: cast_nullable_to_non_nullable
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
abstract class _$$ProfileModelImplCopyWith<$Res>
    implements $ProfileModelCopyWith<$Res> {
  factory _$$ProfileModelImplCopyWith(
          _$ProfileModelImpl value, $Res Function(_$ProfileModelImpl) then) =
      __$$ProfileModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? fullName,
      String? avatarUrl,
      double salary,
      int salaryDate,
      double monthlyLimit,
      String defaultCurrency,
      int financeScore,
      int streakDays,
      DateTime? lastStreakDate,
      bool includeDepreciation,
      bool privacyMode,
      bool onboardingDone,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$ProfileModelImplCopyWithImpl<$Res>
    extends _$ProfileModelCopyWithImpl<$Res, _$ProfileModelImpl>
    implements _$$ProfileModelImplCopyWith<$Res> {
  __$$ProfileModelImplCopyWithImpl(
      _$ProfileModelImpl _value, $Res Function(_$ProfileModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = freezed,
    Object? avatarUrl = freezed,
    Object? salary = null,
    Object? salaryDate = null,
    Object? monthlyLimit = null,
    Object? defaultCurrency = null,
    Object? financeScore = null,
    Object? streakDays = null,
    Object? lastStreakDate = freezed,
    Object? includeDepreciation = null,
    Object? privacyMode = null,
    Object? onboardingDone = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$ProfileModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      fullName: freezed == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      salary: null == salary
          ? _value.salary
          : salary // ignore: cast_nullable_to_non_nullable
              as double,
      salaryDate: null == salaryDate
          ? _value.salaryDate
          : salaryDate // ignore: cast_nullable_to_non_nullable
              as int,
      monthlyLimit: null == monthlyLimit
          ? _value.monthlyLimit
          : monthlyLimit // ignore: cast_nullable_to_non_nullable
              as double,
      defaultCurrency: null == defaultCurrency
          ? _value.defaultCurrency
          : defaultCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      financeScore: null == financeScore
          ? _value.financeScore
          : financeScore // ignore: cast_nullable_to_non_nullable
              as int,
      streakDays: null == streakDays
          ? _value.streakDays
          : streakDays // ignore: cast_nullable_to_non_nullable
              as int,
      lastStreakDate: freezed == lastStreakDate
          ? _value.lastStreakDate
          : lastStreakDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      includeDepreciation: null == includeDepreciation
          ? _value.includeDepreciation
          : includeDepreciation // ignore: cast_nullable_to_non_nullable
              as bool,
      privacyMode: null == privacyMode
          ? _value.privacyMode
          : privacyMode // ignore: cast_nullable_to_non_nullable
              as bool,
      onboardingDone: null == onboardingDone
          ? _value.onboardingDone
          : onboardingDone // ignore: cast_nullable_to_non_nullable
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
class _$ProfileModelImpl implements _ProfileModel {
  const _$ProfileModelImpl(
      {required this.id,
      this.fullName,
      this.avatarUrl,
      this.salary = 0,
      this.salaryDate = 1,
      this.monthlyLimit = 0,
      this.defaultCurrency = 'EGP',
      this.financeScore = 0,
      this.streakDays = 0,
      this.lastStreakDate,
      this.includeDepreciation = false,
      this.privacyMode = false,
      this.onboardingDone = false,
      this.createdAt,
      this.updatedAt});

  factory _$ProfileModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? fullName;
  @override
  final String? avatarUrl;
  @override
  @JsonKey()
  final double salary;
  @override
  @JsonKey()
  final int salaryDate;
  @override
  @JsonKey()
  final double monthlyLimit;
  @override
  @JsonKey()
  final String defaultCurrency;
  @override
  @JsonKey()
  final int financeScore;
  @override
  @JsonKey()
  final int streakDays;
  @override
  final DateTime? lastStreakDate;
  @override
  @JsonKey()
  final bool includeDepreciation;
  @override
  @JsonKey()
  final bool privacyMode;
  @override
  @JsonKey()
  final bool onboardingDone;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'ProfileModel(id: $id, fullName: $fullName, avatarUrl: $avatarUrl, salary: $salary, salaryDate: $salaryDate, monthlyLimit: $monthlyLimit, defaultCurrency: $defaultCurrency, financeScore: $financeScore, streakDays: $streakDays, lastStreakDate: $lastStreakDate, includeDepreciation: $includeDepreciation, privacyMode: $privacyMode, onboardingDone: $onboardingDone, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.salary, salary) || other.salary == salary) &&
            (identical(other.salaryDate, salaryDate) ||
                other.salaryDate == salaryDate) &&
            (identical(other.monthlyLimit, monthlyLimit) ||
                other.monthlyLimit == monthlyLimit) &&
            (identical(other.defaultCurrency, defaultCurrency) ||
                other.defaultCurrency == defaultCurrency) &&
            (identical(other.financeScore, financeScore) ||
                other.financeScore == financeScore) &&
            (identical(other.streakDays, streakDays) ||
                other.streakDays == streakDays) &&
            (identical(other.lastStreakDate, lastStreakDate) ||
                other.lastStreakDate == lastStreakDate) &&
            (identical(other.includeDepreciation, includeDepreciation) ||
                other.includeDepreciation == includeDepreciation) &&
            (identical(other.privacyMode, privacyMode) ||
                other.privacyMode == privacyMode) &&
            (identical(other.onboardingDone, onboardingDone) ||
                other.onboardingDone == onboardingDone) &&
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
      fullName,
      avatarUrl,
      salary,
      salaryDate,
      monthlyLimit,
      defaultCurrency,
      financeScore,
      streakDays,
      lastStreakDate,
      includeDepreciation,
      privacyMode,
      onboardingDone,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileModelImplCopyWith<_$ProfileModelImpl> get copyWith =>
      __$$ProfileModelImplCopyWithImpl<_$ProfileModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileModelImplToJson(
      this,
    );
  }
}

abstract class _ProfileModel implements ProfileModel {
  const factory _ProfileModel(
      {required final String id,
      final String? fullName,
      final String? avatarUrl,
      final double salary,
      final int salaryDate,
      final double monthlyLimit,
      final String defaultCurrency,
      final int financeScore,
      final int streakDays,
      final DateTime? lastStreakDate,
      final bool includeDepreciation,
      final bool privacyMode,
      final bool onboardingDone,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$ProfileModelImpl;

  factory _ProfileModel.fromJson(Map<String, dynamic> json) =
      _$ProfileModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get fullName;
  @override
  String? get avatarUrl;
  @override
  double get salary;
  @override
  int get salaryDate;
  @override
  double get monthlyLimit;
  @override
  String get defaultCurrency;
  @override
  int get financeScore;
  @override
  int get streakDays;
  @override
  DateTime? get lastStreakDate;
  @override
  bool get includeDepreciation;
  @override
  bool get privacyMode;
  @override
  bool get onboardingDone;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$ProfileModelImplCopyWith<_$ProfileModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
