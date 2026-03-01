import 'package:flutter/material.dart';

class AppTheme {
  static const Color bgColor = Color(0xFFFAF7F2); // faf7f2
  static const Color navColor = Color(0xFF2C3E4E); // 2c3e4e
  static const Color accentColor = Color(0xFFB5946E); // b5946e
  static const Color textColor = Color(0xFF2E241F); // 2e241f

  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: bgColor,
      primaryColor: navColor,
      colorScheme: ColorScheme.light(
        primary: navColor,
        secondary: accentColor,
        surface: bgColor,
        onSurface: textColor,
      ),
      fontFamily: 'Inter',
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontFamily: 'Playfair Display', fontWeight: FontWeight.w900, color: textColor),
        displayMedium: TextStyle(fontFamily: 'Playfair Display', fontWeight: FontWeight.w700, color: textColor),
        displaySmall: TextStyle(fontFamily: 'Playfair Display', fontWeight: FontWeight.w700, color: textColor),
        headlineMedium: TextStyle(fontFamily: 'Playfair Display', fontWeight: FontWeight.w700, color: textColor),
        headlineSmall: TextStyle(fontFamily: 'Playfair Display', fontWeight: FontWeight.w700, color: textColor),
        titleLarge: TextStyle(fontFamily: 'Playfair Display', fontWeight: FontWeight.w700, color: textColor),
        bodyLarge: TextStyle(fontFamily: 'Inter', color: textColor),
        bodyMedium: TextStyle(fontFamily: 'Inter', color: textColor),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: navColor,
        foregroundColor: Color(0xFFF5E6D3), // Text color for navbar
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentColor,
          foregroundColor: const Color(0xFF1E2A32),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Inter'),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(60),
          ),
          elevation: 8,
          shadowColor: Colors.black38,
        ),
      ),
    );
  }
}
