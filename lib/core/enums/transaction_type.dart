import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum TransactionType {
  expense,
  income,
  transfer;

  String toJson() => name;

  static TransactionType fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => TransactionType.expense,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case TransactionType.expense:
        return 'مصروف';
      case TransactionType.income:
        return 'دخل';
      case TransactionType.transfer:
        return 'تحويل';
    }
  }

  Color get color {
    switch (this) {
      case TransactionType.expense:
        return AppColors.danger;
      case TransactionType.income:
        return AppColors.success;
      case TransactionType.transfer:
        return AppColors.primary;
    }
  }
}
