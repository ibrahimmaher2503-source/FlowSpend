import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum InstallmentProvider {
  valu,
  aman,
  bank,
  other,
  unknown;

  String toJson() => name;

  static InstallmentProvider fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => InstallmentProvider.unknown,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case InstallmentProvider.valu:
        return 'ﭬاليو';
      case InstallmentProvider.aman:
        return 'أمان';
      case InstallmentProvider.bank:
        return 'بنك';
      case InstallmentProvider.other:
        return 'أخرى';
      case InstallmentProvider.unknown:
        return 'غير معروف';
    }
  }

  Color get color {
    switch (this) {
      case InstallmentProvider.valu:
        return AppColors.primary;
      case InstallmentProvider.aman:
        return AppColors.secondary;
      case InstallmentProvider.bank:
        return AppColors.primaryLight;
      case InstallmentProvider.other:
        return AppColors.textSecondary;
      case InstallmentProvider.unknown:
        return AppColors.textMuted;
    }
  }
}
