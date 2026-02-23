import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum WalletType {
  cash,
  bank,
  mobile_wallet;

  String toJson() => name;

  static WalletType fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => WalletType.cash,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case WalletType.cash:
        return 'كاش';
      case WalletType.bank:
        return 'بنك';
      case WalletType.mobile_wallet:
        return 'محفظة إلكترونية';
    }
  }

  Color get color {
    switch (this) {
      case WalletType.cash:
        return AppColors.success;
      case WalletType.bank:
        return AppColors.primary;
      case WalletType.mobile_wallet:
        return AppColors.secondary;
    }
  }
}
