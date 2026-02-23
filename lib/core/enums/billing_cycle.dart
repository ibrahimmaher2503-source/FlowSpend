import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum BillingCycle {
  monthly,
  yearly;

  String toJson() => name;

  static BillingCycle fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => BillingCycle.monthly,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case BillingCycle.monthly:
        return 'شهري';
      case BillingCycle.yearly:
        return 'سنوي';
    }
  }

  Color get color {
    switch (this) {
      case BillingCycle.monthly:
        return AppColors.primary;
      case BillingCycle.yearly:
        return AppColors.secondary;
    }
  }
}
