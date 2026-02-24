import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum BillingCycle {
  monthly,
  yearly,
  unknown;

  String toJson() => name;

  static BillingCycle fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => BillingCycle.unknown,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case BillingCycle.monthly:
        return 'شهري';
      case BillingCycle.yearly:
        return 'سنوي';
      case BillingCycle.unknown:
        return 'غير معروف';
    }
  }

  Color get color {
    switch (this) {
      case BillingCycle.monthly:
        return AppColors.primary;
      case BillingCycle.yearly:
        return AppColors.secondary;
      case BillingCycle.unknown:
        return AppColors.textMuted;
    }
  }
}
