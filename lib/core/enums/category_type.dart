import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum CategoryType {
  expense,
  income;

  String toJson() => name;

  static CategoryType fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => CategoryType.expense,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case CategoryType.expense:
        return 'مصروف';
      case CategoryType.income:
        return 'دخل';
    }
  }

  Color get color {
    switch (this) {
      case CategoryType.expense:
        return AppColors.danger;
      case CategoryType.income:
        return AppColors.success;
    }
  }
}
