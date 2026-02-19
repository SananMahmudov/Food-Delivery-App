import 'package:flutter/material.dart';
import 'package:food_app/core/constants/app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.white, // Используем твой AppColors
      ),
      // Здесь можно добавить настройки текста, кнопок и т.д.
    );
  }
}