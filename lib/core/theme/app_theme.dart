import 'package:flutter/material.dart';

import 'app_dark_theme.dart';

class AppTheme {
  // Only the dark theme is defined for this premium app
  static ThemeData get darkTheme => AppDarkTheme.theme;

  // Private constructor
  AppTheme._();
}
