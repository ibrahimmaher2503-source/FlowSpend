import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum AssetType {
  hardware,
  gold,
  real_estate,
  other;

  String toJson() => name;

  static AssetType fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => AssetType.other,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case AssetType.hardware:
        return 'أجهزة';
      case AssetType.gold:
        return 'ذهب';
      case AssetType.real_estate:
        return 'عقارات';
      case AssetType.other:
        return 'أخرى';
    }
  }

  Color get color {
    switch (this) {
      case AssetType.hardware:
        return AppColors.primaryLight;
      case AssetType.gold:
        return AppColors.gold;
      case AssetType.real_estate:
        return AppColors.secondary;
      case AssetType.other:
        return AppColors.textSecondary;
    }
  }
}
