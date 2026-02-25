// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'receipt_commentary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReceiptItem _$ReceiptItemFromJson(Map<String, dynamic> json) {
  return _ReceiptItem.fromJson(json);
}

/// @nodoc
mixin _$ReceiptItem {
  String get name => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ReceiptItemCopyWith<ReceiptItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReceiptItemCopyWith<$Res> {
  factory $ReceiptItemCopyWith(
          ReceiptItem value, $Res Function(ReceiptItem) then) =
      _$ReceiptItemCopyWithImpl<$Res, ReceiptItem>;
  @useResult
  $Res call({String name, double price, int quantity});
}

/// @nodoc
class _$ReceiptItemCopyWithImpl<$Res, $Val extends ReceiptItem>
    implements $ReceiptItemCopyWith<$Res> {
  _$ReceiptItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? price = null,
    Object? quantity = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReceiptItemImplCopyWith<$Res>
    implements $ReceiptItemCopyWith<$Res> {
  factory _$$ReceiptItemImplCopyWith(
          _$ReceiptItemImpl value, $Res Function(_$ReceiptItemImpl) then) =
      __$$ReceiptItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, double price, int quantity});
}

/// @nodoc
class __$$ReceiptItemImplCopyWithImpl<$Res>
    extends _$ReceiptItemCopyWithImpl<$Res, _$ReceiptItemImpl>
    implements _$$ReceiptItemImplCopyWith<$Res> {
  __$$ReceiptItemImplCopyWithImpl(
      _$ReceiptItemImpl _value, $Res Function(_$ReceiptItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? price = null,
    Object? quantity = null,
  }) {
    return _then(_$ReceiptItemImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReceiptItemImpl implements _ReceiptItem {
  const _$ReceiptItemImpl(
      {required this.name, required this.price, this.quantity = 1});

  factory _$ReceiptItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReceiptItemImplFromJson(json);

  @override
  final String name;
  @override
  final double price;
  @override
  @JsonKey()
  final int quantity;

  @override
  String toString() {
    return 'ReceiptItem(name: $name, price: $price, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReceiptItemImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name, price, quantity);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReceiptItemImplCopyWith<_$ReceiptItemImpl> get copyWith =>
      __$$ReceiptItemImplCopyWithImpl<_$ReceiptItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReceiptItemImplToJson(
      this,
    );
  }
}

abstract class _ReceiptItem implements ReceiptItem {
  const factory _ReceiptItem(
      {required final String name,
      required final double price,
      final int quantity}) = _$ReceiptItemImpl;

  factory _ReceiptItem.fromJson(Map<String, dynamic> json) =
      _$ReceiptItemImpl.fromJson;

  @override
  String get name;
  @override
  double get price;
  @override
  int get quantity;
  @override
  @JsonKey(ignore: true)
  _$$ReceiptItemImplCopyWith<_$ReceiptItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OcrExtractedData _$OcrExtractedDataFromJson(Map<String, dynamic> json) {
  return _OcrExtractedData.fromJson(json);
}

/// @nodoc
mixin _$OcrExtractedData {
  String get rawText => throw _privateConstructorUsedError;
  List<ReceiptItem> get items => throw _privateConstructorUsedError;
  double? get totalAmount => throw _privateConstructorUsedError;
  String? get merchant => throw _privateConstructorUsedError;
  DateTime? get receiptDate => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OcrExtractedDataCopyWith<OcrExtractedData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OcrExtractedDataCopyWith<$Res> {
  factory $OcrExtractedDataCopyWith(
          OcrExtractedData value, $Res Function(OcrExtractedData) then) =
      _$OcrExtractedDataCopyWithImpl<$Res, OcrExtractedData>;
  @useResult
  $Res call(
      {String rawText,
      List<ReceiptItem> items,
      double? totalAmount,
      String? merchant,
      DateTime? receiptDate});
}

/// @nodoc
class _$OcrExtractedDataCopyWithImpl<$Res, $Val extends OcrExtractedData>
    implements $OcrExtractedDataCopyWith<$Res> {
  _$OcrExtractedDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rawText = null,
    Object? items = null,
    Object? totalAmount = freezed,
    Object? merchant = freezed,
    Object? receiptDate = freezed,
  }) {
    return _then(_value.copyWith(
      rawText: null == rawText
          ? _value.rawText
          : rawText // ignore: cast_nullable_to_non_nullable
              as String,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<ReceiptItem>,
      totalAmount: freezed == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double?,
      merchant: freezed == merchant
          ? _value.merchant
          : merchant // ignore: cast_nullable_to_non_nullable
              as String?,
      receiptDate: freezed == receiptDate
          ? _value.receiptDate
          : receiptDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OcrExtractedDataImplCopyWith<$Res>
    implements $OcrExtractedDataCopyWith<$Res> {
  factory _$$OcrExtractedDataImplCopyWith(_$OcrExtractedDataImpl value,
          $Res Function(_$OcrExtractedDataImpl) then) =
      __$$OcrExtractedDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String rawText,
      List<ReceiptItem> items,
      double? totalAmount,
      String? merchant,
      DateTime? receiptDate});
}

/// @nodoc
class __$$OcrExtractedDataImplCopyWithImpl<$Res>
    extends _$OcrExtractedDataCopyWithImpl<$Res, _$OcrExtractedDataImpl>
    implements _$$OcrExtractedDataImplCopyWith<$Res> {
  __$$OcrExtractedDataImplCopyWithImpl(_$OcrExtractedDataImpl _value,
      $Res Function(_$OcrExtractedDataImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rawText = null,
    Object? items = null,
    Object? totalAmount = freezed,
    Object? merchant = freezed,
    Object? receiptDate = freezed,
  }) {
    return _then(_$OcrExtractedDataImpl(
      rawText: null == rawText
          ? _value.rawText
          : rawText // ignore: cast_nullable_to_non_nullable
              as String,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<ReceiptItem>,
      totalAmount: freezed == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double?,
      merchant: freezed == merchant
          ? _value.merchant
          : merchant // ignore: cast_nullable_to_non_nullable
              as String?,
      receiptDate: freezed == receiptDate
          ? _value.receiptDate
          : receiptDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OcrExtractedDataImpl implements _OcrExtractedData {
  const _$OcrExtractedDataImpl(
      {required this.rawText,
      required final List<ReceiptItem> items,
      this.totalAmount,
      this.merchant,
      this.receiptDate})
      : _items = items;

  factory _$OcrExtractedDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$OcrExtractedDataImplFromJson(json);

  @override
  final String rawText;
  final List<ReceiptItem> _items;
  @override
  List<ReceiptItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final double? totalAmount;
  @override
  final String? merchant;
  @override
  final DateTime? receiptDate;

  @override
  String toString() {
    return 'OcrExtractedData(rawText: $rawText, items: $items, totalAmount: $totalAmount, merchant: $merchant, receiptDate: $receiptDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OcrExtractedDataImpl &&
            (identical(other.rawText, rawText) || other.rawText == rawText) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.merchant, merchant) ||
                other.merchant == merchant) &&
            (identical(other.receiptDate, receiptDate) ||
                other.receiptDate == receiptDate));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      rawText,
      const DeepCollectionEquality().hash(_items),
      totalAmount,
      merchant,
      receiptDate);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OcrExtractedDataImplCopyWith<_$OcrExtractedDataImpl> get copyWith =>
      __$$OcrExtractedDataImplCopyWithImpl<_$OcrExtractedDataImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OcrExtractedDataImplToJson(
      this,
    );
  }
}

abstract class _OcrExtractedData implements OcrExtractedData {
  const factory _OcrExtractedData(
      {required final String rawText,
      required final List<ReceiptItem> items,
      final double? totalAmount,
      final String? merchant,
      final DateTime? receiptDate}) = _$OcrExtractedDataImpl;

  factory _OcrExtractedData.fromJson(Map<String, dynamic> json) =
      _$OcrExtractedDataImpl.fromJson;

  @override
  String get rawText;
  @override
  List<ReceiptItem> get items;
  @override
  double? get totalAmount;
  @override
  String? get merchant;
  @override
  DateTime? get receiptDate;
  @override
  @JsonKey(ignore: true)
  _$$OcrExtractedDataImplCopyWith<_$OcrExtractedDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ReceiptCommentary _$ReceiptCommentaryFromJson(Map<String, dynamic> json) {
  return _ReceiptCommentary.fromJson(json);
}

/// @nodoc
mixin _$ReceiptCommentary {
  String get id => throw _privateConstructorUsedError;
  String get receiptImageUrl => throw _privateConstructorUsedError;
  OcrExtractedData get ocrExtractedData => throw _privateConstructorUsedError;
  String get aiCommentary => throw _privateConstructorUsedError;
  String get emojiUsed => throw _privateConstructorUsedError;
  String get ratingBadge =>
      throw _privateConstructorUsedError; // "Justified", "Questionable", "Wasteful"
  DateTime get generatedAt => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  bool get isDeleted => throw _privateConstructorUsedError;
  DateTime? get deletedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ReceiptCommentaryCopyWith<ReceiptCommentary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReceiptCommentaryCopyWith<$Res> {
  factory $ReceiptCommentaryCopyWith(
          ReceiptCommentary value, $Res Function(ReceiptCommentary) then) =
      _$ReceiptCommentaryCopyWithImpl<$Res, ReceiptCommentary>;
  @useResult
  $Res call(
      {String id,
      String receiptImageUrl,
      OcrExtractedData ocrExtractedData,
      String aiCommentary,
      String emojiUsed,
      String ratingBadge,
      DateTime generatedAt,
      String userId,
      bool isDeleted,
      DateTime? deletedAt});

  $OcrExtractedDataCopyWith<$Res> get ocrExtractedData;
}

/// @nodoc
class _$ReceiptCommentaryCopyWithImpl<$Res, $Val extends ReceiptCommentary>
    implements $ReceiptCommentaryCopyWith<$Res> {
  _$ReceiptCommentaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? receiptImageUrl = null,
    Object? ocrExtractedData = null,
    Object? aiCommentary = null,
    Object? emojiUsed = null,
    Object? ratingBadge = null,
    Object? generatedAt = null,
    Object? userId = null,
    Object? isDeleted = null,
    Object? deletedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      receiptImageUrl: null == receiptImageUrl
          ? _value.receiptImageUrl
          : receiptImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      ocrExtractedData: null == ocrExtractedData
          ? _value.ocrExtractedData
          : ocrExtractedData // ignore: cast_nullable_to_non_nullable
              as OcrExtractedData,
      aiCommentary: null == aiCommentary
          ? _value.aiCommentary
          : aiCommentary // ignore: cast_nullable_to_non_nullable
              as String,
      emojiUsed: null == emojiUsed
          ? _value.emojiUsed
          : emojiUsed // ignore: cast_nullable_to_non_nullable
              as String,
      ratingBadge: null == ratingBadge
          ? _value.ratingBadge
          : ratingBadge // ignore: cast_nullable_to_non_nullable
              as String,
      generatedAt: null == generatedAt
          ? _value.generatedAt
          : generatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      isDeleted: null == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $OcrExtractedDataCopyWith<$Res> get ocrExtractedData {
    return $OcrExtractedDataCopyWith<$Res>(_value.ocrExtractedData, (value) {
      return _then(_value.copyWith(ocrExtractedData: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ReceiptCommentaryImplCopyWith<$Res>
    implements $ReceiptCommentaryCopyWith<$Res> {
  factory _$$ReceiptCommentaryImplCopyWith(_$ReceiptCommentaryImpl value,
          $Res Function(_$ReceiptCommentaryImpl) then) =
      __$$ReceiptCommentaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String receiptImageUrl,
      OcrExtractedData ocrExtractedData,
      String aiCommentary,
      String emojiUsed,
      String ratingBadge,
      DateTime generatedAt,
      String userId,
      bool isDeleted,
      DateTime? deletedAt});

  @override
  $OcrExtractedDataCopyWith<$Res> get ocrExtractedData;
}

/// @nodoc
class __$$ReceiptCommentaryImplCopyWithImpl<$Res>
    extends _$ReceiptCommentaryCopyWithImpl<$Res, _$ReceiptCommentaryImpl>
    implements _$$ReceiptCommentaryImplCopyWith<$Res> {
  __$$ReceiptCommentaryImplCopyWithImpl(_$ReceiptCommentaryImpl _value,
      $Res Function(_$ReceiptCommentaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? receiptImageUrl = null,
    Object? ocrExtractedData = null,
    Object? aiCommentary = null,
    Object? emojiUsed = null,
    Object? ratingBadge = null,
    Object? generatedAt = null,
    Object? userId = null,
    Object? isDeleted = null,
    Object? deletedAt = freezed,
  }) {
    return _then(_$ReceiptCommentaryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      receiptImageUrl: null == receiptImageUrl
          ? _value.receiptImageUrl
          : receiptImageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      ocrExtractedData: null == ocrExtractedData
          ? _value.ocrExtractedData
          : ocrExtractedData // ignore: cast_nullable_to_non_nullable
              as OcrExtractedData,
      aiCommentary: null == aiCommentary
          ? _value.aiCommentary
          : aiCommentary // ignore: cast_nullable_to_non_nullable
              as String,
      emojiUsed: null == emojiUsed
          ? _value.emojiUsed
          : emojiUsed // ignore: cast_nullable_to_non_nullable
              as String,
      ratingBadge: null == ratingBadge
          ? _value.ratingBadge
          : ratingBadge // ignore: cast_nullable_to_non_nullable
              as String,
      generatedAt: null == generatedAt
          ? _value.generatedAt
          : generatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      isDeleted: null == isDeleted
          ? _value.isDeleted
          : isDeleted // ignore: cast_nullable_to_non_nullable
              as bool,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReceiptCommentaryImpl implements _ReceiptCommentary {
  const _$ReceiptCommentaryImpl(
      {required this.id,
      required this.receiptImageUrl,
      required this.ocrExtractedData,
      required this.aiCommentary,
      required this.emojiUsed,
      required this.ratingBadge,
      required this.generatedAt,
      required this.userId,
      this.isDeleted = false,
      this.deletedAt});

  factory _$ReceiptCommentaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReceiptCommentaryImplFromJson(json);

  @override
  final String id;
  @override
  final String receiptImageUrl;
  @override
  final OcrExtractedData ocrExtractedData;
  @override
  final String aiCommentary;
  @override
  final String emojiUsed;
  @override
  final String ratingBadge;
// "Justified", "Questionable", "Wasteful"
  @override
  final DateTime generatedAt;
  @override
  final String userId;
  @override
  @JsonKey()
  final bool isDeleted;
  @override
  final DateTime? deletedAt;

  @override
  String toString() {
    return 'ReceiptCommentary(id: $id, receiptImageUrl: $receiptImageUrl, ocrExtractedData: $ocrExtractedData, aiCommentary: $aiCommentary, emojiUsed: $emojiUsed, ratingBadge: $ratingBadge, generatedAt: $generatedAt, userId: $userId, isDeleted: $isDeleted, deletedAt: $deletedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReceiptCommentaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.receiptImageUrl, receiptImageUrl) ||
                other.receiptImageUrl == receiptImageUrl) &&
            (identical(other.ocrExtractedData, ocrExtractedData) ||
                other.ocrExtractedData == ocrExtractedData) &&
            (identical(other.aiCommentary, aiCommentary) ||
                other.aiCommentary == aiCommentary) &&
            (identical(other.emojiUsed, emojiUsed) ||
                other.emojiUsed == emojiUsed) &&
            (identical(other.ratingBadge, ratingBadge) ||
                other.ratingBadge == ratingBadge) &&
            (identical(other.generatedAt, generatedAt) ||
                other.generatedAt == generatedAt) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.isDeleted, isDeleted) ||
                other.isDeleted == isDeleted) &&
            (identical(other.deletedAt, deletedAt) ||
                other.deletedAt == deletedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      receiptImageUrl,
      ocrExtractedData,
      aiCommentary,
      emojiUsed,
      ratingBadge,
      generatedAt,
      userId,
      isDeleted,
      deletedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReceiptCommentaryImplCopyWith<_$ReceiptCommentaryImpl> get copyWith =>
      __$$ReceiptCommentaryImplCopyWithImpl<_$ReceiptCommentaryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReceiptCommentaryImplToJson(
      this,
    );
  }
}

abstract class _ReceiptCommentary implements ReceiptCommentary {
  const factory _ReceiptCommentary(
      {required final String id,
      required final String receiptImageUrl,
      required final OcrExtractedData ocrExtractedData,
      required final String aiCommentary,
      required final String emojiUsed,
      required final String ratingBadge,
      required final DateTime generatedAt,
      required final String userId,
      final bool isDeleted,
      final DateTime? deletedAt}) = _$ReceiptCommentaryImpl;

  factory _ReceiptCommentary.fromJson(Map<String, dynamic> json) =
      _$ReceiptCommentaryImpl.fromJson;

  @override
  String get id;
  @override
  String get receiptImageUrl;
  @override
  OcrExtractedData get ocrExtractedData;
  @override
  String get aiCommentary;
  @override
  String get emojiUsed;
  @override
  String get ratingBadge;
  @override // "Justified", "Questionable", "Wasteful"
  DateTime get generatedAt;
  @override
  String get userId;
  @override
  bool get isDeleted;
  @override
  DateTime? get deletedAt;
  @override
  @JsonKey(ignore: true)
  _$$ReceiptCommentaryImplCopyWith<_$ReceiptCommentaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
