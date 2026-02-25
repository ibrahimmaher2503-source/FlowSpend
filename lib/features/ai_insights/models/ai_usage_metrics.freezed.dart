// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_usage_metrics.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AIUsageMetrics _$AIUsageMetricsFromJson(Map<String, dynamic> json) {
  return _AIUsageMetrics.fromJson(json);
}

/// @nodoc
mixin _$AIUsageMetrics {
  String get id => throw _privateConstructorUsedError;
  AiFeatureType get featureType => throw _privateConstructorUsedError;
  int get apiCallCount => throw _privateConstructorUsedError;
  int? get tokensUsed => throw _privateConstructorUsedError;
  int get responseTimeMs => throw _privateConstructorUsedError;
  bool get successStatus => throw _privateConstructorUsedError;
  String? get errorType =>
      throw _privateConstructorUsedError; // "network", "rate_limit", "validation", "timeout", "unknown"
  DateTime get timestamp => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AIUsageMetricsCopyWith<AIUsageMetrics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AIUsageMetricsCopyWith<$Res> {
  factory $AIUsageMetricsCopyWith(
          AIUsageMetrics value, $Res Function(AIUsageMetrics) then) =
      _$AIUsageMetricsCopyWithImpl<$Res, AIUsageMetrics>;
  @useResult
  $Res call(
      {String id,
      AiFeatureType featureType,
      int apiCallCount,
      int? tokensUsed,
      int responseTimeMs,
      bool successStatus,
      String? errorType,
      DateTime timestamp,
      String userId});
}

/// @nodoc
class _$AIUsageMetricsCopyWithImpl<$Res, $Val extends AIUsageMetrics>
    implements $AIUsageMetricsCopyWith<$Res> {
  _$AIUsageMetricsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? featureType = null,
    Object? apiCallCount = null,
    Object? tokensUsed = freezed,
    Object? responseTimeMs = null,
    Object? successStatus = null,
    Object? errorType = freezed,
    Object? timestamp = null,
    Object? userId = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      featureType: null == featureType
          ? _value.featureType
          : featureType // ignore: cast_nullable_to_non_nullable
              as AiFeatureType,
      apiCallCount: null == apiCallCount
          ? _value.apiCallCount
          : apiCallCount // ignore: cast_nullable_to_non_nullable
              as int,
      tokensUsed: freezed == tokensUsed
          ? _value.tokensUsed
          : tokensUsed // ignore: cast_nullable_to_non_nullable
              as int?,
      responseTimeMs: null == responseTimeMs
          ? _value.responseTimeMs
          : responseTimeMs // ignore: cast_nullable_to_non_nullable
              as int,
      successStatus: null == successStatus
          ? _value.successStatus
          : successStatus // ignore: cast_nullable_to_non_nullable
              as bool,
      errorType: freezed == errorType
          ? _value.errorType
          : errorType // ignore: cast_nullable_to_non_nullable
              as String?,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AIUsageMetricsImplCopyWith<$Res>
    implements $AIUsageMetricsCopyWith<$Res> {
  factory _$$AIUsageMetricsImplCopyWith(_$AIUsageMetricsImpl value,
          $Res Function(_$AIUsageMetricsImpl) then) =
      __$$AIUsageMetricsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      AiFeatureType featureType,
      int apiCallCount,
      int? tokensUsed,
      int responseTimeMs,
      bool successStatus,
      String? errorType,
      DateTime timestamp,
      String userId});
}

/// @nodoc
class __$$AIUsageMetricsImplCopyWithImpl<$Res>
    extends _$AIUsageMetricsCopyWithImpl<$Res, _$AIUsageMetricsImpl>
    implements _$$AIUsageMetricsImplCopyWith<$Res> {
  __$$AIUsageMetricsImplCopyWithImpl(
      _$AIUsageMetricsImpl _value, $Res Function(_$AIUsageMetricsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? featureType = null,
    Object? apiCallCount = null,
    Object? tokensUsed = freezed,
    Object? responseTimeMs = null,
    Object? successStatus = null,
    Object? errorType = freezed,
    Object? timestamp = null,
    Object? userId = null,
  }) {
    return _then(_$AIUsageMetricsImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      featureType: null == featureType
          ? _value.featureType
          : featureType // ignore: cast_nullable_to_non_nullable
              as AiFeatureType,
      apiCallCount: null == apiCallCount
          ? _value.apiCallCount
          : apiCallCount // ignore: cast_nullable_to_non_nullable
              as int,
      tokensUsed: freezed == tokensUsed
          ? _value.tokensUsed
          : tokensUsed // ignore: cast_nullable_to_non_nullable
              as int?,
      responseTimeMs: null == responseTimeMs
          ? _value.responseTimeMs
          : responseTimeMs // ignore: cast_nullable_to_non_nullable
              as int,
      successStatus: null == successStatus
          ? _value.successStatus
          : successStatus // ignore: cast_nullable_to_non_nullable
              as bool,
      errorType: freezed == errorType
          ? _value.errorType
          : errorType // ignore: cast_nullable_to_non_nullable
              as String?,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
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
class _$AIUsageMetricsImpl implements _AIUsageMetrics {
  const _$AIUsageMetricsImpl(
      {required this.id,
      required this.featureType,
      required this.apiCallCount,
      this.tokensUsed,
      required this.responseTimeMs,
      required this.successStatus,
      this.errorType,
      required this.timestamp,
      required this.userId});

  factory _$AIUsageMetricsImpl.fromJson(Map<String, dynamic> json) =>
      _$$AIUsageMetricsImplFromJson(json);

  @override
  final String id;
  @override
  final AiFeatureType featureType;
  @override
  final int apiCallCount;
  @override
  final int? tokensUsed;
  @override
  final int responseTimeMs;
  @override
  final bool successStatus;
  @override
  final String? errorType;
// "network", "rate_limit", "validation", "timeout", "unknown"
  @override
  final DateTime timestamp;
  @override
  final String userId;

  @override
  String toString() {
    return 'AIUsageMetrics(id: $id, featureType: $featureType, apiCallCount: $apiCallCount, tokensUsed: $tokensUsed, responseTimeMs: $responseTimeMs, successStatus: $successStatus, errorType: $errorType, timestamp: $timestamp, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AIUsageMetricsImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.featureType, featureType) ||
                other.featureType == featureType) &&
            (identical(other.apiCallCount, apiCallCount) ||
                other.apiCallCount == apiCallCount) &&
            (identical(other.tokensUsed, tokensUsed) ||
                other.tokensUsed == tokensUsed) &&
            (identical(other.responseTimeMs, responseTimeMs) ||
                other.responseTimeMs == responseTimeMs) &&
            (identical(other.successStatus, successStatus) ||
                other.successStatus == successStatus) &&
            (identical(other.errorType, errorType) ||
                other.errorType == errorType) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, featureType, apiCallCount,
      tokensUsed, responseTimeMs, successStatus, errorType, timestamp, userId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AIUsageMetricsImplCopyWith<_$AIUsageMetricsImpl> get copyWith =>
      __$$AIUsageMetricsImplCopyWithImpl<_$AIUsageMetricsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AIUsageMetricsImplToJson(
      this,
    );
  }
}

abstract class _AIUsageMetrics implements AIUsageMetrics {
  const factory _AIUsageMetrics(
      {required final String id,
      required final AiFeatureType featureType,
      required final int apiCallCount,
      final int? tokensUsed,
      required final int responseTimeMs,
      required final bool successStatus,
      final String? errorType,
      required final DateTime timestamp,
      required final String userId}) = _$AIUsageMetricsImpl;

  factory _AIUsageMetrics.fromJson(Map<String, dynamic> json) =
      _$AIUsageMetricsImpl.fromJson;

  @override
  String get id;
  @override
  AiFeatureType get featureType;
  @override
  int get apiCallCount;
  @override
  int? get tokensUsed;
  @override
  int get responseTimeMs;
  @override
  bool get successStatus;
  @override
  String? get errorType;
  @override // "network", "rate_limit", "validation", "timeout", "unknown"
  DateTime get timestamp;
  @override
  String get userId;
  @override
  @JsonKey(ignore: true)
  _$$AIUsageMetricsImplCopyWith<_$AIUsageMetricsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
