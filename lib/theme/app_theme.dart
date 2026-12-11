import 'package:flutter/material.dart';
class AppTheme {
  static const primaryColor = Color(0xFF1B4332);
  static const backgroundColor = Color(0xFFF8F7F2);
  static const secondaryColor = Color(0xFFE8EFE6);
  static final lightTheme = ThemeData(useMaterial3: true,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
    appBarTheme: const AppBarTheme(backgroundColor: backgroundColor,
      foregroundColor: primaryColor, elevation: 0));
}
