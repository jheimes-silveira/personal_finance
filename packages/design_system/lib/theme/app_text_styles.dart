import 'package:flutter/material.dart';

/// Constantes de tamanho de fonte
class AppTextSizes {
  static const double displayLarge = 57;
  static const double displayMedium = 45;
  static const double displaySmall = 36;
  static const double headlineLarge = 32;
  static const double headlineMedium = 28;
  static const double headlineSmall = 24;
  static const double titleLarge = 22;
  static const double titleMedium = 16;
  static const double titleSmall = 14;
  static const double bodyLarge = 16;
  static const double bodyMedium = 14;
  static const double bodySmall = 12;
  static const double labelLarge = 14;
  static const double labelMedium = 12;
  static const double labelSmall = 11;
}

/// Constantes de peso da fonte
class AppFontWeights {
  static const FontWeight display = FontWeight.w400;
  static const FontWeight headline = FontWeight.w400;
  static const FontWeight title = FontWeight.w500;
  static const FontWeight body = FontWeight.w400;
  static const FontWeight label = FontWeight.w500;
}

/// Constantes de altura da linha
class AppLineHeights {
  static const double display = 1.12;
  static const double headline = 1.25;
  static const double title = 1.5;
  static const double body = 1.5;
  static const double label = 1.43;
}

/// Constantes de espaçamento entre letras
class AppLetterSpacing {
  static const double display = -0.25;
  static const double headline = 0;
  static const double title = 0.15;
  static const double body = 0.5;
  static const double label = 0.1;
}

/// Estilos de texto padrão
class AppTextStyles {
  static TextStyle displayLarge(Color color) => TextStyle(
    fontSize: AppTextSizes.displayLarge,
    fontWeight: AppFontWeights.display,
    height: AppLineHeights.display,
    letterSpacing: AppLetterSpacing.display,
    color: color,
  );

  static TextStyle displayMedium(Color color) => TextStyle(
    fontSize: AppTextSizes.displayMedium,
    fontWeight: AppFontWeights.display,
    height: AppLineHeights.display,
    letterSpacing: AppLetterSpacing.display,
    color: color,
  );

  static TextStyle displaySmall(Color color) => TextStyle(
    fontSize: AppTextSizes.displaySmall,
    fontWeight: AppFontWeights.display,
    height: AppLineHeights.display,
    letterSpacing: AppLetterSpacing.display,
    color: color,
  );

  static TextStyle headlineLarge(Color color) => TextStyle(
    fontSize: AppTextSizes.headlineLarge,
    fontWeight: AppFontWeights.headline,
    height: AppLineHeights.headline,
    letterSpacing: AppLetterSpacing.headline,
    color: color,
  );

  static TextStyle headlineMedium(Color color) => TextStyle(
    fontSize: AppTextSizes.headlineMedium,
    fontWeight: AppFontWeights.headline,
    height: AppLineHeights.headline,
    letterSpacing: AppLetterSpacing.headline,
    color: color,
  );

  static TextStyle headlineSmall(Color color) => TextStyle(
    fontSize: AppTextSizes.headlineSmall,
    fontWeight: AppFontWeights.headline,
    height: AppLineHeights.headline,
    letterSpacing: AppLetterSpacing.headline,
    color: color,
  );

  static TextStyle titleLarge(Color color) => TextStyle(
    fontSize: AppTextSizes.titleLarge,
    fontWeight: AppFontWeights.title,
    height: AppLineHeights.title,
    letterSpacing: AppLetterSpacing.title,
    color: color,
  );

  static TextStyle titleMedium(Color color) => TextStyle(
    fontSize: AppTextSizes.titleMedium,
    fontWeight: AppFontWeights.title,
    height: AppLineHeights.title,
    letterSpacing: AppLetterSpacing.title,
    color: color,
  );

  static TextStyle titleSmall(Color color) => TextStyle(
    fontSize: AppTextSizes.titleSmall,
    fontWeight: AppFontWeights.title,
    height: AppLineHeights.title,
    letterSpacing: AppLetterSpacing.title,
    color: color,
  );

  static TextStyle bodyLarge(Color color) => TextStyle(
    fontSize: AppTextSizes.bodyLarge,
    fontWeight: AppFontWeights.body,
    height: AppLineHeights.body,
    letterSpacing: AppLetterSpacing.body,
    color: color,
  );

  static TextStyle bodyMedium(Color color) => TextStyle(
    fontSize: AppTextSizes.bodyMedium,
    fontWeight: AppFontWeights.body,
    height: AppLineHeights.body,
    letterSpacing: AppLetterSpacing.body,
    color: color,
  );

  static TextStyle bodySmall(Color color) => TextStyle(
    fontSize: AppTextSizes.bodySmall,
    fontWeight: AppFontWeights.body,
    height: AppLineHeights.body,
    letterSpacing: AppLetterSpacing.body,
    color: color,
  );

  static TextStyle labelLarge(Color color) => TextStyle(
    fontSize: AppTextSizes.labelLarge,
    fontWeight: AppFontWeights.label,
    height: AppLineHeights.label,
    letterSpacing: AppLetterSpacing.label,
    color: color,
  );

  static TextStyle labelMedium(Color color) => TextStyle(
    fontSize: AppTextSizes.labelMedium,
    fontWeight: AppFontWeights.label,
    height: AppLineHeights.label,
    letterSpacing: AppLetterSpacing.label,
    color: color,
  );

  static TextStyle labelSmall(Color color) => TextStyle(
    fontSize: AppTextSizes.labelSmall,
    fontWeight: AppFontWeights.label,
    height: AppLineHeights.label,
    letterSpacing: AppLetterSpacing.label,
    color: color,
  );
}
