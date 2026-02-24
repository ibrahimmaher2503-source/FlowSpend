import 'package:hive/hive.dart';

part 'hive_category.g.dart';

@HiveType(typeId: 2)
class HiveCategory extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String name;

  @HiveField(3)
  final String? nameAr;

  @HiveField(4)
  final String? icon;

  @HiveField(5)
  final String? color;

  @HiveField(6)
  final String type;

  @HiveField(7)
  final double monthlyBudget;

  @HiveField(8)
  final bool isSystem;

  @HiveField(9)
  final int sortOrder;

  @HiveField(10)
  final DateTime? createdAt;

  @HiveField(11)
  final DateTime? updatedAt;

  HiveCategory({
    required this.id,
    required this.userId,
    required this.name,
    this.nameAr,
    this.icon,
    this.color,
    required this.type,
    required this.monthlyBudget,
    required this.isSystem,
    required this.sortOrder,
    this.createdAt,
    this.updatedAt,
  });

  /// Convert to Map compatible with CategoryModel.fromJson()
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'name_ar': nameAr,
      'icon': icon,
      'color': color,
      'type': type,
      'monthly_budget': monthlyBudget,
      'is_system': isSystem,
      'sort_order': sortOrder,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  /// Create from CategoryModel.toJson() output
  factory HiveCategory.fromMap(Map<String, dynamic> map) {
    return HiveCategory(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      name: map['name'] as String,
      nameAr: map['name_ar'] as String?,
      icon: map['icon'] as String?,
      color: map['color'] as String?,
      type: map['type'] as String,
      monthlyBudget: (map['monthly_budget'] as num).toDouble(),
      isSystem: map['is_system'] as bool,
      sortOrder: (map['sort_order'] as num).toInt(),
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
      updatedAt: map['updated_at'] != null
          ? DateTime.parse(map['updated_at'] as String)
          : null,
    );
  }
}
