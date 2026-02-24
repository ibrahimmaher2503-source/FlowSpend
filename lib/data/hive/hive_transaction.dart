import 'package:hive/hive.dart';

part 'hive_transaction.g.dart';

@HiveType(typeId: 0)
class HiveTransaction extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String? walletId;

  @HiveField(3)
  final String? categoryId;

  @HiveField(4)
  final String? toWalletId;

  @HiveField(5)
  final double amount;

  @HiveField(6)
  final String type;

  @HiveField(7)
  final String? description;

  @HiveField(8)
  final String? note;

  @HiveField(9)
  final DateTime date;

  @HiveField(10)
  final String? projectTag;

  @HiveField(11)
  final bool isReimbursable;

  @HiveField(12)
  final DateTime? reimbursedAt;

  @HiveField(13)
  final String? reimbursedBy;

  @HiveField(14)
  final String? subscriptionId;

  @HiveField(15)
  final String? installmentId;

  @HiveField(16)
  final String? recurringId;

  @HiveField(17)
  final String? savingsGoalId;

  @HiveField(18)
  final String? receiptUrl;

  @HiveField(19)
  final double? locationLat;

  @HiveField(20)
  final double? locationLng;

  @HiveField(21)
  final String? locationName;

  @HiveField(22)
  final String? mood;

  @HiveField(23)
  final String source;

  @HiveField(24)
  final String? rawSms;

  @HiveField(25)
  final bool isDeleted;

  @HiveField(26)
  final DateTime? deletedAt;

  @HiveField(27)
  final DateTime? createdAt;

  @HiveField(28)
  final DateTime? updatedAt;

  HiveTransaction({
    required this.id,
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
    required this.isReimbursable,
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
    required this.source,
    this.rawSms,
    required this.isDeleted,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  /// Convert to Map compatible with TransactionModel.fromJson()
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'wallet_id': walletId,
      'category_id': categoryId,
      'to_wallet_id': toWalletId,
      'amount': amount,
      'type': type,
      'description': description,
      'note': note,
      'date': date.toIso8601String(),
      'project_tag': projectTag,
      'is_reimbursable': isReimbursable,
      'reimbursed_at': reimbursedAt?.toIso8601String(),
      'reimbursed_by': reimbursedBy,
      'subscription_id': subscriptionId,
      'installment_id': installmentId,
      'recurring_id': recurringId,
      'savings_goal_id': savingsGoalId,
      'receipt_url': receiptUrl,
      'location_lat': locationLat,
      'location_lng': locationLng,
      'location_name': locationName,
      'mood': mood,
      'source': source,
      'raw_sms': rawSms,
      'is_deleted': isDeleted,
      'deleted_at': deletedAt?.toIso8601String(),
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  /// Create from TransactionModel.toJson() output
  factory HiveTransaction.fromMap(Map<String, dynamic> map) {
    return HiveTransaction(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      walletId: map['wallet_id'] as String?,
      categoryId: map['category_id'] as String?,
      toWalletId: map['to_wallet_id'] as String?,
      amount: (map['amount'] as num).toDouble(),
      type: map['type'] as String,
      description: map['description'] as String?,
      note: map['note'] as String?,
      date: DateTime.parse(map['date'] as String),
      projectTag: map['project_tag'] as String?,
      isReimbursable: map['is_reimbursable'] as bool,
      reimbursedAt: map['reimbursed_at'] != null
          ? DateTime.parse(map['reimbursed_at'] as String)
          : null,
      reimbursedBy: map['reimbursed_by'] as String?,
      subscriptionId: map['subscription_id'] as String?,
      installmentId: map['installment_id'] as String?,
      recurringId: map['recurring_id'] as String?,
      savingsGoalId: map['savings_goal_id'] as String?,
      receiptUrl: map['receipt_url'] as String?,
      locationLat: (map['location_lat'] as num?)?.toDouble(),
      locationLng: (map['location_lng'] as num?)?.toDouble(),
      locationName: map['location_name'] as String?,
      mood: map['mood'] as String?,
      source: map['source'] as String,
      rawSms: map['raw_sms'] as String?,
      isDeleted: map['is_deleted'] as bool,
      deletedAt: map['deleted_at'] != null
          ? DateTime.parse(map['deleted_at'] as String)
          : null,
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'] as String)
          : null,
      updatedAt: map['updated_at'] != null
          ? DateTime.parse(map['updated_at'] as String)
          : null,
    );
  }
}
