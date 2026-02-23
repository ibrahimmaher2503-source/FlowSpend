import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum ImpulseDecision {
  bought,
  resisted,
  pending;

  String toJson() => name;

  static ImpulseDecision fromJson(String json) {
    return values.firstWhere(
      (e) => e.name == json,
      orElse: () => ImpulseDecision.pending,
    );
  }

  String toArabicLabel() {
    switch (this) {
      case ImpulseDecision.bought:
        return 'اشتريت';
      case ImpulseDecision.resisted:
        return 'قاومت';
      case ImpulseDecision.pending:
        return 'لسه بفكر';
    }
  }

  Color get color {
    switch (this) {
      case ImpulseDecision.bought:
        return AppColors.danger;
      case ImpulseDecision.resisted:
        return AppColors.success;
      case ImpulseDecision.pending:
        return AppColors.accent;
    }
  }
}
