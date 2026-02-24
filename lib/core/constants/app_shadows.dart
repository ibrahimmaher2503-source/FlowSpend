import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppShadows {
  // Card Shadow
  static final List<BoxShadow> card = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.15),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.05),
      blurRadius: 4,
      offset: const Offset(0, 2),
    ),
  ];

  // Glow Shadow (purple)
  static final List<BoxShadow> purpleGlow = [
    BoxShadow(
      color: AppColors.surfaceElevated.withValues(alpha: 0.05),
      blurRadius: 15,
      spreadRadius: 2,
      offset: const Offset(0, 4),
    ),
  ];

  // None
  static const List<BoxShadow> none = [];

  // Private constructor to prevent instantiation
  AppShadows._();
}
