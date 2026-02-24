import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/enums/transaction_type.dart';
import '../../core/extensions/num_extensions.dart';

class AmountDisplay extends StatelessWidget {
  final double amount;
  final TransactionType type;
  final TextStyle? style;
  final bool showSign;
  final bool showCurrency;

  const AmountDisplay({
    super.key,
    required this.amount,
    required this.type,
    this.style,
    this.showSign = true,
    this.showCurrency = true,
  });

  @override
  Widget build(BuildContext context) {
    Color getTextColor() {
      switch (type) {
        case TransactionType.income:
          return AppColors.secondary;
        case TransactionType.expense:
          return AppColors.danger;
        case TransactionType.transfer:
          return AppColors.textSecondary;
        case TransactionType.unknown:
          return AppColors.textPrimary;
      }
    }

    String getSign() {
      if (!showSign) return '';
      switch (type) {
        case TransactionType.income:
          return '+';
        case TransactionType.expense:
          return '-';
        case TransactionType.transfer:
          return '';
        case TransactionType.unknown:
          return '';
      }
    }

    final String formattedAmount =
        showCurrency ? amount.toCurrency() : amount.toArabicNum();

    return Text(
      '${getSign()}$formattedAmount', // Assuming RTL text context but numbers are LTR inherently
      textDirection: TextDirection
          .ltr, // Force LTR so negative signs are always on the left mathematically if wanted, or rely on Arabic context
      style: style?.copyWith(color: getTextColor()) ??
          AppTextStyles.bodyLarge.copyWith(
              color: getTextColor(), fontWeight: FontWeight.bold, fontSize: 16,),
    );
  }
}
