// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'savings_goal_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SavingsGoalModel _$SavingsGoalModelFromJson(Map<String, dynamic> json) {
  return _SavingsGoalModel.fromJson(json);
}

/// @nodoc
mixin _$SavingsGoalModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get nameAr => throw _privateConstructorUsedError;
  double get targetAmount => throw _privateConstructorUsedError;
  double get currentAmount => throw _privateConstructorUsedError;
  double get monthlyTarget => throw _privateConstructorUsedError;
  DateTime? get deadline => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;
  bool get autoContribute => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SavingsGoalModelCopyWith<SavingsGoalModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SavingsGoalModelCopyWith<$Res> {
  factory $SavingsGoalModelCopyWith(
          SavingsGoalModel value, $Res Function(SavingsGoalModel) then) =
      _$SavingsGoalModelCopyWithImpl<$Res, SavingsGoalModel>;
  @useResult
  $Res call(
      {String id,
      String userId,
      String name,
      String? nameAr,
      double targetAmount,
      double currentAmount,
      double monthlyTarget,
      DateTime? deadline,
      String? imageUrl,
      String? icon,
      String? color,
      bool isCompleted,
      DateTime? completedAt,
      bool autoContribute,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$SavingsGoalModelCopyWithImpl<$Res, $Val extends SavingsGoalModel>
    implements $SavingsGoalModelCopyWith<$Res> {
  _$SavingsGoalModelCopyWithImpl(this._value, this._then);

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
    Object? nameAr = freezed,
    Object? targetAmount = null,
    Object? currentAmount = null,
    Object? monthlyTarget = null,
    Object? deadline = freezed,
    Object? imageUrl = freezed,
    Object? icon = freezed,
    Object? color = freezed,
    Object? isCompleted = null,
    Object? completedAt = freezed,
    Object? autoContribute = null,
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
      nameAr: freezed == nameAr
          ? _value.nameAr
          : nameAr // ignore: cast_nullable_to_non_nullable
              as String?,
      targetAmount: null == targetAmount
          ? _value.targetAmount
          : targetAmount // ignore: cast_nullable_to_non_nullable
              as double,
      currentAmount: null == currentAmount
          ? _value.currentAmount
          : currentAmount // ignore: cast_nullable_to_non_nullable
              as double,
      monthlyTarget: null == monthlyTarget
          ? _value.monthlyTarget
          : monthlyTarget // ignore: cast_nullable_to_non_nullable
              as double,
      deadline: freezed == deadline
          ? _value.deadline
          : deadline // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      autoContribute: null == autoContribute
          ? _value.autoContribute
          : autoContribute // ignore: cast_nullable_to_non_nullable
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
abstract class _$$SavingsGoalModelImplCopyWith<$Res>
    implements $SavingsGoalModelCopyWith<$Res> {
  factory _$$SavingsGoalModelImplCopyWith(_$SavingsGoalModelImpl value,
          $Res Function(_$SavingsGoalModelImpl) then) =
      __$$SavingsGoalModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String name,
      String? nameAr,
      double targetAmount,
      double currentAmount,
      double monthlyTarget,
      DateTime? deadline,
      String? imageUrl,
      String? icon,
      String? color,
      bool isCompleted,
      DateTime? completedAt,
      bool autoContribute,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$SavingsGoalModelImplCopyWithImpl<$Res>
    extends _$SavingsGoalModelCopyWithImpl<$Res, _$SavingsGoalModelImpl>
    implements _$$SavingsGoalModelImplCopyWith<$Res> {
  __$$SavingsGoalModelImplCopyWithImpl(_$SavingsGoalModelImpl _value,
      $Res Function(_$SavingsGoalModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? name = null,
    Object? nameAr = freezed,
    Object? targetAmount = null,
    Object? currentAmount = null,
    Object? monthlyTarget = null,
    Object? deadline = freezed,
    Object? imageUrl = freezed,
    Object? icon = freezed,
    Object? color = freezed,
    Object? isCompleted = null,
    Object? completedAt = freezed,
    Object? autoContribute = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$SavingsGoalModelImpl(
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
      nameAr: freezed == nameAr
          ? _value.nameAr
          : nameAr // ignore: cast_nullable_to_non_nullable
              as String?,
      targetAmount: null == targetAmount
          ? _value.targetAmount
          : targetAmount // ignore: cast_nullable_to_non_nullable
              as double,
      currentAmount: null == currentAmount
          ? _value.currentAmount
          : currentAmount // ignore: cast_nullable_to_non_nullable
              as double,
      monthlyTarget: null == monthlyTarget
          ? _value.monthlyTarget
          : monthlyTarget // ignore: cast_nullable_to_non_nullable
              as double,
      deadline: freezed == deadline
          ? _value.deadline
          : deadline // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      autoContribute: null == autoContribute
          ? _value.autoContribute
          : autoContribute // ignore: cast_nullable_to_non_nullable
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
class _$SavingsGoalModelImpl implements _SavingsGoalModel {
  const _$SavingsGoalModelImpl(
      {required this.id,
      required this.userId,
      required this.name,
      this.nameAr,
      required this.targetAmount,
      this.currentAmount = 0,
      this.monthlyTarget = 0,
      this.deadline,
      this.imageUrl,
      this.icon,
      this.color,
      this.isCompleted = false,
      this.completedAt,
      this.autoContribute = false,
      this.createdAt,
      this.updatedAt});

  factory _$SavingsGoalModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SavingsGoalModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String name;
  @override
  final String? nameAr;
  @override
  final double targetAmount;
  @override
  @JsonKey()
  final double currentAmount;
  @override
  @JsonKey()
  final double monthlyTarget;
  @override
  final DateTime? deadline;
  @override
  final String? imageUrl;
  @override
  final String? icon;
  @override
  final String? color;
  @override
  @JsonKey()
  final bool isCompleted;
  @override
  final DateTime? completedAt;
  @override
  @JsonKey()
  final bool autoContribute;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'SavingsGoalModel(id: $id, userId: $userId, name: $name, nameAr: $nameAr, targetAmount: $targetAmount, currentAmount: $currentAmount, monthlyTarget: $monthlyTarget, deadline: $deadline, imageUrl: $imageUrl, icon: $icon, color: $color, isCompleted: $isCompleted, completedAt: $completedAt, autoContribute: $autoContribute, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SavingsGoalModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.nameAr, nameAr) || other.nameAr == nameAr) &&
            (identical(other.targetAmount, targetAmount) ||
                other.targetAmount == targetAmount) &&
            (identical(other.currentAmount, currentAmount) ||
                other.currentAmount == currentAmount) &&
            (identical(other.monthlyTarget, monthlyTarget) ||
                other.monthlyTarget == monthlyTarget) &&
            (identical(other.deadline, deadline) ||
                other.deadline == deadline) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.autoContribute, autoContribute) ||
                other.autoContribute == autoContribute) &&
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
      nameAr,
      targetAmount,
      currentAmount,
      monthlyTarget,
      deadline,
      imageUrl,
      icon,
      color,
      isCompleted,
      completedAt,
      autoContribute,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SavingsGoalModelImplCopyWith<_$SavingsGoalModelImpl> get copyWith =>
      __$$SavingsGoalModelImplCopyWithImpl<_$SavingsGoalModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SavingsGoalModelImplToJson(
      this,
    );
  }
}

abstract class _SavingsGoalModel implements SavingsGoalModel {
  const factory _SavingsGoalModel(
      {required final String id,
      required final String userId,
      required final String name,
      final String? nameAr,
      required final double targetAmount,
      final double currentAmount,
      final double monthlyTarget,
      final DateTime? deadline,
      final String? imageUrl,
      final String? icon,
      final String? color,
      final bool isCompleted,
      final DateTime? completedAt,
      final bool autoContribute,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$SavingsGoalModelImpl;

  factory _SavingsGoalModel.fromJson(Map<String, dynamic> json) =
      _$SavingsGoalModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get name;
  @override
  String? get nameAr;
  @override
  double get targetAmount;
  @override
  double get currentAmount;
  @override
  double get monthlyTarget;
  @override
  DateTime? get deadline;
  @override
  String? get imageUrl;
  @override
  String? get icon;
  @override
  String? get color;
  @override
  bool get isCompleted;
  @override
  DateTime? get completedAt;
  @override
  bool get autoContribute;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$SavingsGoalModelImplCopyWith<_$SavingsGoalModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
