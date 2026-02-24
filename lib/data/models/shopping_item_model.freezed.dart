// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shopping_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ShoppingItemModel _$ShoppingItemModelFromJson(Map<String, dynamic> json) {
  return _ShoppingItemModel.fromJson(json);
}

/// @nodoc
mixin _$ShoppingItemModel {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String? get categoryId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double? get estimatedPrice => throw _privateConstructorUsedError;
  double? get actualPrice => throw _privateConstructorUsedError;
  String? get projectTag => throw _privateConstructorUsedError;
  int get priority => throw _privateConstructorUsedError;
  bool get isPurchased => throw _privateConstructorUsedError;
  DateTime? get purchasedAt => throw _privateConstructorUsedError;
  String? get walletId => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ShoppingItemModelCopyWith<ShoppingItemModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingItemModelCopyWith<$Res> {
  factory $ShoppingItemModelCopyWith(
          ShoppingItemModel value, $Res Function(ShoppingItemModel) then) =
      _$ShoppingItemModelCopyWithImpl<$Res, ShoppingItemModel>;
  @useResult
  $Res call(
      {String id,
      String userId,
      String? categoryId,
      String name,
      double? estimatedPrice,
      double? actualPrice,
      String? projectTag,
      int priority,
      bool isPurchased,
      DateTime? purchasedAt,
      String? walletId,
      String? notes,
      DateTime? createdAt});
}

/// @nodoc
class _$ShoppingItemModelCopyWithImpl<$Res, $Val extends ShoppingItemModel>
    implements $ShoppingItemModelCopyWith<$Res> {
  _$ShoppingItemModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? categoryId = freezed,
    Object? name = null,
    Object? estimatedPrice = freezed,
    Object? actualPrice = freezed,
    Object? projectTag = freezed,
    Object? priority = null,
    Object? isPurchased = null,
    Object? purchasedAt = freezed,
    Object? walletId = freezed,
    Object? notes = freezed,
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
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedPrice: freezed == estimatedPrice
          ? _value.estimatedPrice
          : estimatedPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      actualPrice: freezed == actualPrice
          ? _value.actualPrice
          : actualPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      projectTag: freezed == projectTag
          ? _value.projectTag
          : projectTag // ignore: cast_nullable_to_non_nullable
              as String?,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as int,
      isPurchased: null == isPurchased
          ? _value.isPurchased
          : isPurchased // ignore: cast_nullable_to_non_nullable
              as bool,
      purchasedAt: freezed == purchasedAt
          ? _value.purchasedAt
          : purchasedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      walletId: freezed == walletId
          ? _value.walletId
          : walletId // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ShoppingItemModelImplCopyWith<$Res>
    implements $ShoppingItemModelCopyWith<$Res> {
  factory _$$ShoppingItemModelImplCopyWith(_$ShoppingItemModelImpl value,
          $Res Function(_$ShoppingItemModelImpl) then) =
      __$$ShoppingItemModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String? categoryId,
      String name,
      double? estimatedPrice,
      double? actualPrice,
      String? projectTag,
      int priority,
      bool isPurchased,
      DateTime? purchasedAt,
      String? walletId,
      String? notes,
      DateTime? createdAt});
}

/// @nodoc
class __$$ShoppingItemModelImplCopyWithImpl<$Res>
    extends _$ShoppingItemModelCopyWithImpl<$Res, _$ShoppingItemModelImpl>
    implements _$$ShoppingItemModelImplCopyWith<$Res> {
  __$$ShoppingItemModelImplCopyWithImpl(_$ShoppingItemModelImpl _value,
      $Res Function(_$ShoppingItemModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? categoryId = freezed,
    Object? name = null,
    Object? estimatedPrice = freezed,
    Object? actualPrice = freezed,
    Object? projectTag = freezed,
    Object? priority = null,
    Object? isPurchased = null,
    Object? purchasedAt = freezed,
    Object? walletId = freezed,
    Object? notes = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$ShoppingItemModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedPrice: freezed == estimatedPrice
          ? _value.estimatedPrice
          : estimatedPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      actualPrice: freezed == actualPrice
          ? _value.actualPrice
          : actualPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      projectTag: freezed == projectTag
          ? _value.projectTag
          : projectTag // ignore: cast_nullable_to_non_nullable
              as String?,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as int,
      isPurchased: null == isPurchased
          ? _value.isPurchased
          : isPurchased // ignore: cast_nullable_to_non_nullable
              as bool,
      purchasedAt: freezed == purchasedAt
          ? _value.purchasedAt
          : purchasedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      walletId: freezed == walletId
          ? _value.walletId
          : walletId // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ShoppingItemModelImpl implements _ShoppingItemModel {
  const _$ShoppingItemModelImpl(
      {required this.id,
      required this.userId,
      this.categoryId,
      required this.name,
      this.estimatedPrice,
      this.actualPrice,
      this.projectTag,
      this.priority = 0,
      this.isPurchased = false,
      this.purchasedAt,
      this.walletId,
      this.notes,
      this.createdAt});

  factory _$ShoppingItemModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShoppingItemModelImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String? categoryId;
  @override
  final String name;
  @override
  final double? estimatedPrice;
  @override
  final double? actualPrice;
  @override
  final String? projectTag;
  @override
  @JsonKey()
  final int priority;
  @override
  @JsonKey()
  final bool isPurchased;
  @override
  final DateTime? purchasedAt;
  @override
  final String? walletId;
  @override
  final String? notes;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'ShoppingItemModel(id: $id, userId: $userId, categoryId: $categoryId, name: $name, estimatedPrice: $estimatedPrice, actualPrice: $actualPrice, projectTag: $projectTag, priority: $priority, isPurchased: $isPurchased, purchasedAt: $purchasedAt, walletId: $walletId, notes: $notes, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingItemModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.estimatedPrice, estimatedPrice) ||
                other.estimatedPrice == estimatedPrice) &&
            (identical(other.actualPrice, actualPrice) ||
                other.actualPrice == actualPrice) &&
            (identical(other.projectTag, projectTag) ||
                other.projectTag == projectTag) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.isPurchased, isPurchased) ||
                other.isPurchased == isPurchased) &&
            (identical(other.purchasedAt, purchasedAt) ||
                other.purchasedAt == purchasedAt) &&
            (identical(other.walletId, walletId) ||
                other.walletId == walletId) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      categoryId,
      name,
      estimatedPrice,
      actualPrice,
      projectTag,
      priority,
      isPurchased,
      purchasedAt,
      walletId,
      notes,
      createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingItemModelImplCopyWith<_$ShoppingItemModelImpl> get copyWith =>
      __$$ShoppingItemModelImplCopyWithImpl<_$ShoppingItemModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShoppingItemModelImplToJson(
      this,
    );
  }
}

abstract class _ShoppingItemModel implements ShoppingItemModel {
  const factory _ShoppingItemModel(
      {required final String id,
      required final String userId,
      final String? categoryId,
      required final String name,
      final double? estimatedPrice,
      final double? actualPrice,
      final String? projectTag,
      final int priority,
      final bool isPurchased,
      final DateTime? purchasedAt,
      final String? walletId,
      final String? notes,
      final DateTime? createdAt}) = _$ShoppingItemModelImpl;

  factory _ShoppingItemModel.fromJson(Map<String, dynamic> json) =
      _$ShoppingItemModelImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String? get categoryId;
  @override
  String get name;
  @override
  double? get estimatedPrice;
  @override
  double? get actualPrice;
  @override
  String? get projectTag;
  @override
  int get priority;
  @override
  bool get isPurchased;
  @override
  DateTime? get purchasedAt;
  @override
  String? get walletId;
  @override
  String? get notes;
  @override
  DateTime? get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$ShoppingItemModelImplCopyWith<_$ShoppingItemModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
