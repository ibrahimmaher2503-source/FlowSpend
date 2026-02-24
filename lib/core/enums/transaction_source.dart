import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum TransactionSource {
  manual,
  sms,
  voice,
  recurring,
  api,
  ocr,
  unknown;

  String toJson() => name;

  static TransactionSource fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => TransactionSource.unknown,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case TransactionSource.manual:
        return 'يدوي';
      case TransactionSource.sms:
        return 'رسالة';
      case TransactionSource.voice:
        return 'صوت';
      case TransactionSource.recurring:
        return 'متكرر';
      case TransactionSource.api:
        return 'API';
      case TransactionSource.ocr:
        return 'فاتورة ممسوحة';
      case TransactionSource.unknown:
        return 'غير معروف';
    }
  }

  Color get color {
    switch (this) {
      case TransactionSource.manual:
        return AppColors.primary;
      case TransactionSource.sms:
        return AppColors.secondary;
      case TransactionSource.voice:
        return AppColors.accent;
      case TransactionSource.recurring:
        return AppColors.success;
      case TransactionSource.api:
        return AppColors.primaryLight;
      case TransactionSource.ocr:
        return AppColors.textMuted;
      case TransactionSource.unknown:
        return AppColors.textMuted;
    }
  }
}
