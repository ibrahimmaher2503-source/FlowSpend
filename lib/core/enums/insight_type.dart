import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';

/// Insight type for Monthly Insights feature
///
/// User Story 4: Monthly Insights Feed
enum InsightType {
  savingsOpportunity,
  positivePattern;

  // ─── JSON Serialization ───────────────────────────────────────────────

  String toJson() {
    switch (this) {
      case InsightType.savingsOpportunity:
        return 'savings_opportunity';
      case InsightType.positivePattern:
        return 'positive_pattern';
    }
  }

  static InsightType fromJson(String value) {
    switch (value) {
      case 'savings_opportunity':
        return InsightType.savingsOpportunity;
      case 'positive_pattern':
        return InsightType.positivePattern;
      default:
        throw ArgumentError('Unknown InsightType: $value');
    }
  }

  // ─── Arabic Display Label ─────────────────────────────────────────────

  String toArabicLabel() {
    switch (this) {
      case InsightType.savingsOpportunity:
        return AppStrings.savingsOpportunity;
      case InsightType.positivePattern:
        return AppStrings.positivePattern;
    }
  }

  // ─── Color Coding ─────────────────────────────────────────────────────

  /// Returns accent color for the insight type
  /// - Savings Opportunity: Yellow/Amber (AppColors.accent)
  /// - Positive Pattern: Purple (AppColors.primary)
  Color get color {
    switch (this) {
      case InsightType.savingsOpportunity:
        return AppColors.accent; // Yellow/Amber
      case InsightType.positivePattern:
        return AppColors.primary; // Purple
    }
  }

  // ─── Icon ─────────────────────────────────────────────────────────────

  IconData get icon {
    switch (this) {
      case InsightType.savingsOpportunity:
        return Icons.savings_outlined;
      case InsightType.positivePattern:
        return Icons.trending_up;
    }
  }
}
