import 'package:flutter/material.dart';

class AppTheme {
  static const double pagePadding = 16.0;
  static const double cardRadius = 12.0;

  static const Color primaryDark = Color(0xFF0F2027);
  static const Color keyBgDark = Color(0xFF203A43);
  static const Color turquoiseAccent = Color(0xFF2C5364);
  static const Color emeraldAccent = Color(0xFF00B4DB);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF0F4F8),
        primaryColor: primaryDark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryDark,
          brightness: Brightness.light,
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: primaryDark,
        primaryColor: primaryDark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryDark,
          brightness: Brightness.dark,
        ),
      );
}
