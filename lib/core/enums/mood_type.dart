import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum MoodType {
  happy,
  normal,
  stressed,
  tired;

  String toJson() => name;

  static MoodType fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => MoodType.normal,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case MoodType.happy:
        return 'مبسوط';
      case MoodType.normal:
        return 'عادي';
      case MoodType.stressed:
        return 'مضغوط';
      case MoodType.tired:
        return 'تعبان';
    }
  }

  Color get color {
    switch (this) {
      case MoodType.happy:
        return AppColors.success;
      case MoodType.normal:
        return AppColors.primaryLight;
      case MoodType.stressed:
        return AppColors.accent;
      case MoodType.tired:
        return AppColors.textSecondary;
    }
  }
}
