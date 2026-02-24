import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import '../constants/app_colors.dart';

enum AssetType {
  hardware,
  gold,
  @JsonValue('real_estate')
  realEstate,
  other,
  unknown;

  String toJson() => name;

  static AssetType fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => AssetType.unknown,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case AssetType.hardware:
        return 'أجهزة';
      case AssetType.gold:
        return 'ذهب';
      case AssetType.realEstate:
        return 'عقارات';
      case AssetType.other:
        return 'أخرى';
      case AssetType.unknown:
        return 'غير معروف';
    }
  }

  Color get color {
    switch (this) {
      case AssetType.hardware:
        return AppColors.primaryLight;
      case AssetType.gold:
        return AppColors.gold;
      case AssetType.realEstate:
        return AppColors.secondary;
      case AssetType.other:
        return AppColors.textSecondary;
      case AssetType.unknown:
        return AppColors.textMuted;
    }
  }
}
