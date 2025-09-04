import 'package:flutter/material.dart';
import '../theme/app_text_styles.dart';

class DsTextTheme {
  // Estilos de texto
  final TextStyle displayLarge;
  final TextStyle displayMedium;
  final TextStyle displaySmall;
  final TextStyle headlineLarge;
  final TextStyle headlineMedium;
  final TextStyle headlineSmall;
  final TextStyle titleLarge;
  final TextStyle titleMedium;
  final TextStyle titleSmall;
  final TextStyle bodyLarge;
  final TextStyle bodyMedium;
  final TextStyle bodySmall;
  final TextStyle labelLarge;
  final TextStyle labelMedium;
  final TextStyle labelSmall;

  DsTextTheme({
    required Color textPrimary,
    required Color textSecondary,
    required Color textHint,
  }) : displayLarge = AppTextStyles.displayLarge(textPrimary),
       displayMedium = AppTextStyles.displayMedium(textPrimary),
       displaySmall = AppTextStyles.displaySmall(textPrimary),
       headlineLarge = AppTextStyles.headlineLarge(textPrimary),
       headlineMedium = AppTextStyles.headlineMedium(textPrimary),
       headlineSmall = AppTextStyles.headlineSmall(textPrimary),
       titleLarge = AppTextStyles.titleLarge(textPrimary),
       titleMedium = AppTextStyles.titleMedium(textPrimary),
       titleSmall = AppTextStyles.titleSmall(textPrimary),
       bodyLarge = AppTextStyles.bodyLarge(textPrimary),
       bodyMedium = AppTextStyles.bodyMedium(textPrimary),
       bodySmall = AppTextStyles.bodySmall(textSecondary),
       labelLarge = AppTextStyles.labelLarge(textPrimary),
       labelMedium = AppTextStyles.labelMedium(textSecondary),
       labelSmall = AppTextStyles.labelSmall(textHint);

  // Método para criar um TextTheme do Flutter
  TextTheme toTextTheme() {
    return TextTheme(
      displayLarge: displayLarge,
      displayMedium: displayMedium,
      displaySmall: displaySmall,
      headlineLarge: headlineLarge,
      headlineMedium: headlineMedium,
      headlineSmall: headlineSmall,
      titleLarge: titleLarge,
      titleMedium: titleMedium,
      titleSmall: titleSmall,
      bodyLarge: bodyLarge,
      bodyMedium: bodyMedium,
      bodySmall: bodySmall,
      labelLarge: labelLarge,
      labelMedium: labelMedium,
      labelSmall: labelSmall,
    );
  }
}
