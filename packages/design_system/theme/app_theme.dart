import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';


class AppTheme {
  static DsTheme get lightTheme {
    return DsTheme(
      textTheme: DsTextTheme(
        textPrimary: AppColors.textPrimary,
        textSecondary: AppColors.textSecondary,
        textHint: AppColors.textHint,
      ),
      dividerTheme: const DividerThemeData(
        endIndent: 0,
        indent: 0,
       space: 0,
      ),
      colors: DsColors(
        primary: AppColors.success,
        secondary: AppColors.transfer,
        accent: AppColors.accent,
        background: AppColors.background,
        surface: AppColors.surface,
        card: AppColors.card,
        textPrimary: AppColors.textPrimary,
        textSecondary: AppColors.textSecondary,
        textHint: AppColors.textHint,
        success: AppColors.success,
        error: AppColors.error,
        warning: AppColors.warning,
        info: AppColors.info,
        income: AppColors.income,
        expense: AppColors.expense,
        transfer: AppColors.transfer,
        chartColors: AppColors.chartColors,
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.success,
        brightness: Brightness.light,
        primary: AppColors.success,
        secondary: AppColors.transfer,
        tertiary: AppColors.accent,
        background: AppColors.background,
        surface: AppColors.surface,
        error: AppColors.error,
      ),
      scaffoldBackgroundColor: AppColors.background,
      cardTheme: CardTheme(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: AppColors.card,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.success,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.success,
          foregroundColor: AppColors.surface,
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.success,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.textHint.withOpacity(0.5)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.textHint.withOpacity(0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.success),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.success,
        unselectedItemColor: AppColors.textSecondary,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.success,
        foregroundColor: AppColors.surface,
      ),
    );
  }

  static DsTheme get darkTheme {
    return DsTheme(
      textTheme: DsTextTheme(
        textPrimary: AppColors.textPrimary,
        textSecondary: AppColors.textSecondary,
        textHint: AppColors.textHint,
      ),
      colors: DsColors(
        primary: AppColors.success,
        secondary: AppColors.transfer,
        accent: AppColors.accent,
        background: AppColors.background,
        surface: AppColors.surface,
        card: AppColors.card,
        textPrimary: AppColors.textPrimary,
        textSecondary: AppColors.textSecondary,
        textHint: AppColors.textHint,
        success: AppColors.success,
        error: AppColors.error,
        warning: AppColors.warning,
        info: AppColors.info,
        income: AppColors.income,
        expense: AppColors.expense,
        transfer: AppColors.transfer,
        chartColors: AppColors.chartColors,
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.success,
        brightness: Brightness.dark,
        primary: AppColors.success,
        secondary: AppColors.transfer,
        tertiary: AppColors.accent,
        background: AppColors.textPrimary,
        surface: AppColors.textSecondary,
        error: AppColors.error,
      ),
      scaffoldBackgroundColor: AppColors.textPrimary,
      cardTheme: CardTheme(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: AppColors.textSecondary,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.textSecondary,
        foregroundColor: AppColors.success,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.success,
          foregroundColor: AppColors.surface,
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.success,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.textPrimary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.textHint.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.textHint.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.success),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.textSecondary,
        selectedItemColor: AppColors.success,
        unselectedItemColor: AppColors.textHint,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.success,
        foregroundColor: AppColors.surface,
      ),
    );
  }
}
