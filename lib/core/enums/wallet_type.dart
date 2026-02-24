import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import '../constants/app_colors.dart';

enum WalletType {
  cash,
  bank,
  @JsonValue('mobile_wallet')
  mobileWallet,
  unknown;

  String toJson() => name;

  static WalletType fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => WalletType.unknown,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case WalletType.cash:
        return 'كاش';
      case WalletType.bank:
        return 'بنك';
      case WalletType.mobileWallet:
        return 'محفظة إلكترونية';
      case WalletType.unknown:
        return 'غير معروف';
    }
  }

  Color get color {
    switch (this) {
      case WalletType.cash:
        return AppColors.success;
      case WalletType.bank:
        return AppColors.primary;
      case WalletType.mobileWallet:
        return AppColors.secondary;
      case WalletType.unknown:
        return AppColors.textMuted;
    }
  }
}
