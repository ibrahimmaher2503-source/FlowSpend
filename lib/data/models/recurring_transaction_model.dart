import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/enums/transaction_type.dart';
import '../../core/enums/frequency_type.dart';

part 'recurring_transaction_model.freezed.dart';
part 'recurring_transaction_model.g.dart';

@freezed
class RecurringTransactionModel with _$RecurringTransactionModel {
  const factory RecurringTransactionModel({
    required String id,
    required String userId,
    String? walletId,
    String? categoryId,
    required double amount,
    required TransactionType type,
    String? description,
    required FrequencyType frequency,
    int? dayOfMonth,
    required DateTime nextDate,
    DateTime? lastRunDate,
    @Default(true) bool isActive,
    @Default(false) bool autoAdd,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RecurringTransactionModel;

  factory RecurringTransactionModel.fromJson(Map<String, dynamic> json) =>
      _$RecurringTransactionModelFromJson(json);

  factory RecurringTransactionModel.fromMap(Map<String, dynamic> map) =>
      RecurringTransactionModel.fromJson(map);
}
