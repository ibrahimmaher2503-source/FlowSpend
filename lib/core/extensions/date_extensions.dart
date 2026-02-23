import 'package:intl/intl.dart';

extension DateExtensions on DateTime {
  bool isToday() {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool isYesterday() {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  bool isThisMonth() {
    final now = DateTime.now();
    return year == now.year && month == now.month;
  }

  bool isThisWeek() {
    final now = DateTime.now();
    // Assuming week starts on Saturday for Egypt/Middle East
    final startOfWeek = now.subtract(Duration(days: (now.weekday + 1) % 7));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));

    final dateToCheck = DateTime(year, month, day);
    final start =
        DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);
    final end = DateTime(endOfWeek.year, endOfWeek.month, endOfWeek.day);

    return dateToCheck.isAfter(start.subtract(const Duration(days: 1))) &&
        dateToCheck.isBefore(end.add(const Duration(days: 1)));
  }

  String toArabicDate() {
    return DateFormat('EEEE، d MMMM', 'ar_EG').format(this);
  }

  String toMonthYear() {
    return DateFormat('MMMM yyyy', 'ar_EG').format(this);
  }

  String dayOfMonthAr() {
    return DateFormat('d', 'ar_EG').format(this);
  }
}
