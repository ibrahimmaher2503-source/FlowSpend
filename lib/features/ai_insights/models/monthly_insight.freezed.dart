// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monthly_insight.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MonthlyInsight _$MonthlyInsightFromJson(Map<String, dynamic> json) {
  return _MonthlyInsight.fromJson(json);
}

/// @nodoc
mixin _$MonthlyInsight {
  String get id => throw _privateConstructorUsedError;
  InsightType get insightType => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  double? get calculatedImpact =>
      throw _privateConstructorUsedError; // EGP amount (savings opportunity) or % improvement
  String? get icon =>
      throw _privateConstructorUsedError; // Icon name (optional override, defaults to insightType.icon)
  String? get accentColor =>
      throw _privateConstructorUsedError; // Hex color (optional override, defaults to insightType.color)
  DateTime get generatedAt => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MonthlyInsightCopyWith<MonthlyInsight> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MonthlyInsightCopyWith<$Res> {
  factory $MonthlyInsightCopyWith(
          MonthlyInsight value, $Res Function(MonthlyInsight) then) =
      _$MonthlyInsightCopyWithImpl<$Res, MonthlyInsight>;
  @useResult
  $Res call(
      {String id,
      InsightType insightType,
      String title,
      String description,
      double? calculatedImpact,
      String? icon,
      String? accentColor,
      DateTime generatedAt,
      String userId});
}

/// @nodoc
class _$MonthlyInsightCopyWithImpl<$Res, $Val extends MonthlyInsight>
    implements $MonthlyInsightCopyWith<$Res> {
  _$MonthlyInsightCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? insightType = null,
    Object? title = null,
    Object? description = null,
    Object? calculatedImpact = freezed,
    Object? icon = freezed,
    Object? accentColor = freezed,
    Object? generatedAt = null,
    Object? userId = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      insightType: null == insightType
          ? _value.insightType
          : insightType // ignore: cast_nullable_to_non_nullable
              as InsightType,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedImpact: freezed == calculatedImpact
          ? _value.calculatedImpact
          : calculatedImpact // ignore: cast_nullable_to_non_nullable
              as double?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      accentColor: freezed == accentColor
          ? _value.accentColor
          : accentColor // ignore: cast_nullable_to_non_nullable
              as String?,
      generatedAt: null == generatedAt
          ? _value.generatedAt
          : generatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MonthlyInsightImplCopyWith<$Res>
    implements $MonthlyInsightCopyWith<$Res> {
  factory _$$MonthlyInsightImplCopyWith(_$MonthlyInsightImpl value,
          $Res Function(_$MonthlyInsightImpl) then) =
      __$$MonthlyInsightImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      InsightType insightType,
      String title,
      String description,
      double? calculatedImpact,
      String? icon,
      String? accentColor,
      DateTime generatedAt,
      String userId});
}

/// @nodoc
class __$$MonthlyInsightImplCopyWithImpl<$Res>
    extends _$MonthlyInsightCopyWithImpl<$Res, _$MonthlyInsightImpl>
    implements _$$MonthlyInsightImplCopyWith<$Res> {
  __$$MonthlyInsightImplCopyWithImpl(
      _$MonthlyInsightImpl _value, $Res Function(_$MonthlyInsightImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? insightType = null,
    Object? title = null,
    Object? description = null,
    Object? calculatedImpact = freezed,
    Object? icon = freezed,
    Object? accentColor = freezed,
    Object? generatedAt = null,
    Object? userId = null,
  }) {
    return _then(_$MonthlyInsightImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      insightType: null == insightType
          ? _value.insightType
          : insightType // ignore: cast_nullable_to_non_nullable
              as InsightType,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedImpact: freezed == calculatedImpact
          ? _value.calculatedImpact
          : calculatedImpact // ignore: cast_nullable_to_non_nullable
              as double?,
      icon: freezed == icon
          ? _value.icon
          : icon // ignore: cast_nullable_to_non_nullable
              as String?,
      accentColor: freezed == accentColor
          ? _value.accentColor
          : accentColor // ignore: cast_nullable_to_non_nullable
              as String?,
      generatedAt: null == generatedAt
          ? _value.generatedAt
          : generatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MonthlyInsightImpl implements _MonthlyInsight {
  const _$MonthlyInsightImpl(
      {required this.id,
      required this.insightType,
      required this.title,
      required this.description,
      this.calculatedImpact,
      this.icon,
      this.accentColor,
      required this.generatedAt,
      required this.userId});

  factory _$MonthlyInsightImpl.fromJson(Map<String, dynamic> json) =>
      _$$MonthlyInsightImplFromJson(json);

  @override
  final String id;
  @override
  final InsightType insightType;
  @override
  final String title;
  @override
  final String description;
  @override
  final double? calculatedImpact;
// EGP amount (savings opportunity) or % improvement
  @override
  final String? icon;
// Icon name (optional override, defaults to insightType.icon)
  @override
  final String? accentColor;
// Hex color (optional override, defaults to insightType.color)
  @override
  final DateTime generatedAt;
  @override
  final String userId;

  @override
  String toString() {
    return 'MonthlyInsight(id: $id, insightType: $insightType, title: $title, description: $description, calculatedImpact: $calculatedImpact, icon: $icon, accentColor: $accentColor, generatedAt: $generatedAt, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MonthlyInsightImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.insightType, insightType) ||
                other.insightType == insightType) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.calculatedImpact, calculatedImpact) ||
                other.calculatedImpact == calculatedImpact) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.accentColor, accentColor) ||
                other.accentColor == accentColor) &&
            (identical(other.generatedAt, generatedAt) ||
                other.generatedAt == generatedAt) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, insightType, title,
      description, calculatedImpact, icon, accentColor, generatedAt, userId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MonthlyInsightImplCopyWith<_$MonthlyInsightImpl> get copyWith =>
      __$$MonthlyInsightImplCopyWithImpl<_$MonthlyInsightImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MonthlyInsightImplToJson(
      this,
    );
  }
}

abstract class _MonthlyInsight implements MonthlyInsight {
  const factory _MonthlyInsight(
      {required final String id,
      required final InsightType insightType,
      required final String title,
      required final String description,
      final double? calculatedImpact,
      final String? icon,
      final String? accentColor,
      required final DateTime generatedAt,
      required final String userId}) = _$MonthlyInsightImpl;

  factory _MonthlyInsight.fromJson(Map<String, dynamic> json) =
      _$MonthlyInsightImpl.fromJson;

  @override
  String get id;
  @override
  InsightType get insightType;
  @override
  String get title;
  @override
  String get description;
  @override
  double? get calculatedImpact;
  @override // EGP amount (savings opportunity) or % improvement
  String? get icon;
  @override // Icon name (optional override, defaults to insightType.icon)
  String? get accentColor;
  @override // Hex color (optional override, defaults to insightType.color)
  DateTime get generatedAt;
  @override
  String get userId;
  @override
  @JsonKey(ignore: true)
  _$$MonthlyInsightImplCopyWith<_$MonthlyInsightImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
