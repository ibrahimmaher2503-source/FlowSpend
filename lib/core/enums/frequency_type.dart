import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum FrequencyType {
  daily,
  weekly,
  monthly,
  yearly;

  String toJson() => name;

  static FrequencyType fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => FrequencyType.monthly,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case FrequencyType.daily:
        return 'يومي';
      case FrequencyType.weekly:
        return 'أسبوعي';
      case FrequencyType.monthly:
        return 'شهري';
      case FrequencyType.yearly:
        return 'سنوي';
    }
  }

  Color get color {
    switch (this) {
      case FrequencyType.daily:
        return AppColors.accent;
      case FrequencyType.weekly:
        return AppColors.primaryLight;
      case FrequencyType.monthly:
        return AppColors.primary;
      case FrequencyType.yearly:
        return AppColors.secondary;
    }
  }
}
