import 'package:hive/hive.dart';

part 'hive_wallet.g.dart';

@HiveType(typeId: 1)
class HiveWallet extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String name;

  @HiveField(3)
  final String? nameAr;

  @HiveField(4)
  final double balance;

  @HiveField(5)
  final String type;

  @HiveField(6)
  final String? icon;

  @HiveField(7)
  final String? color;

  @HiveField(8)
  final bool isHidden;

  @HiveField(9)
  final bool isActive;

  @HiveField(10)
  final int sortOrder;

  @HiveField(11)
  final DateTime? createdAt;

  @HiveField(12)
  final DateTime? updatedAt;

  HiveWallet({
    required this.id,
    required this.userId,
    required this.name,
    this.nameAr,
    required this.balance,
    required this.type,
    this.icon,
    this.color,
    required this.isHidden,
    required this.isActive,
    required this.sortOrder,
    this.createdAt,
    this.updatedAt,
  });

  /// Convert to Map compatible with WalletModel.fromJson()
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'name_ar': nameAr,
      'balance': balance,
      'type': type,
      'icon': icon,
      'color': color,
      'is_hidden': isHidden,
      'is_active': isActive,
      'sort_order': sortOrder,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  /// Create from WalletModel.toJson() output
  factory HiveWallet.fromMap(Map<String, dynamic> map) {
    return HiveWallet(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      name: map['name'] as String,
      nameAr: map['name_ar'] as String?,
      balance: (map['balance'] as num).toDouble(),
      type: map['type'] as String,
      icon: map['icon'] as String?,
      color: map['color'] as String?,
      isHidden: map['is_hidden'] as bool,
      isActive: map['is_active'] as bool,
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
