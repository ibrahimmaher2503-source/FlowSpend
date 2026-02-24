import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/enums/category_type.dart';

part 'category_model.freezed.dart';
part 'category_model.g.dart';

@freezed
class CategoryModel with _$CategoryModel {
  const factory CategoryModel({
    required String id,
    required String userId,
    required String name,
    String? nameAr,
    String? icon,
    String? color,
    required CategoryType type,
    @Default(0) double monthlyBudget,
    @Default(false) bool isSystem,
    @Default(0) int sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _CategoryModel;

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  factory CategoryModel.fromMap(Map<String, dynamic> map) =>
      CategoryModel.fromJson(map);
}
