import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/extensions/date_extensions.dart';

class MonthPicker extends StatelessWidget {
  final DateTime selectedMonth;
  final ValueChanged<DateTime> onChanged;

  const MonthPicker({
    super.key,
    required this.selectedMonth,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_right,
              color: AppColors
                  .textPrimary,), // Right arrow goes to previous month in RTL
          onPressed: () {
            onChanged(DateTime(selectedMonth.year, selectedMonth.month - 1));
          },
        ),
        InkWell(
          onTap: () {
            // TODO: show full month picker dialog
          },
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              selectedMonth.toMonthYear(), // e.g., "يناير ٢٠٢٥"
              style: AppTextStyles.h3,
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.chevron_left,
              color: AppColors
                  .textPrimary,), // Left arrow goes to next month in RTL
          onPressed: () {
            onChanged(DateTime(selectedMonth.year, selectedMonth.month + 1));
          },
        ),
      ],
    );
  }
}
