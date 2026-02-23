import 'package:intl/intl.dart';

extension NumExtensions on num {
  bool get isPositive => this > 0;
  bool get isNegative => this < 0;

  String toCurrency() {
    // Format as 12,450 ج.م
    final format = NumberFormat.currency(
      locale: 'ar_EG',
      symbol: 'ج.م',
      decimalDigits: this % 1 == 0 ? 0 : 2, // Only show decimals if not whole
    );
    return format.format(this);
  }

  String toArabicNum() {
    // Converts 123 -> ١٢٣
    final format = NumberFormat.decimalPattern('ar_EG');
    return format.format(this);
  }

  String toCompact() {
    // Format as ١٢.٤ ألف
    final format = NumberFormat.compact(locale: 'ar_EG');
    return format.format(this);
  }
}
