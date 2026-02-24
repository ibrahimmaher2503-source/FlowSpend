import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum CategoryType {
  expense,
  income,
  unknown;

  String toJson() => name;

  static CategoryType fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => CategoryType.unknown,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case CategoryType.expense:
        return 'مصروف';
      case CategoryType.income:
        return 'دخل';
      case CategoryType.unknown:
        return 'غير معروف';
    }
  }

  Color get color {
    switch (this) {
      case CategoryType.expense:
        return AppColors.danger;
      case CategoryType.income:
        return AppColors.success;
      case CategoryType.unknown:
        return AppColors.textMuted;
    }
  }
}
