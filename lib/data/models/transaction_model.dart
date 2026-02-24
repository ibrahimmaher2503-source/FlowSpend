import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/enums/transaction_type.dart';
import '../../core/enums/transaction_source.dart';
import '../../core/enums/mood_type.dart';

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

@freezed
class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    required String id,
    required String userId,
    String? walletId,
    String? categoryId,
    String? toWalletId,
    required double amount,
    required TransactionType type,
    String? description,
    String? note,
    required DateTime date,
    String? projectTag,
    @Default(false) bool isReimbursable,
    DateTime? reimbursedAt,
    String? reimbursedBy,
    String? subscriptionId,
    String? installmentId,
    String? recurringId,
    String? savingsGoalId,
    String? receiptUrl,
    double? locationLat,
    double? locationLng,
    String? locationName,
    MoodType? mood,
    @Default(TransactionSource.manual) TransactionSource source,
    String? rawSms,
    @Default(false) bool isDeleted,
    DateTime? deletedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);

  factory TransactionModel.fromMap(Map<String, dynamic> map) =>
      TransactionModel.fromJson(map);
}
