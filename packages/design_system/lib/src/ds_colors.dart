import 'package:flutter/material.dart';

class DsColors {
  // Cores principais
  final Color primary;
  final Color secondary;
  final Color accent;

  // Cores de fundo
  final Color background;
  final Color surface;
  final Color card;

  // Cores de texto
  final Color textPrimary;
  final Color textSecondary;
  final Color textHint;

  // Cores de status
  final Color success;
  final Color error;
  final Color warning;
  final Color info;

  // Cores de transações
  final Color income;
  final Color expense;
  final Color transfer;

  // Cores de gráficos
  final List<Color> chartColors;

  DsColors({
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.background,
    required this.surface,
    required this.card,
    required this.textPrimary,
    required this.textSecondary,
    required this.textHint,
    required this.success,
    required this.error,
    required this.warning,
    required this.info,
    required this.income,
    required this.expense,
    required this.transfer,
    required this.chartColors,
  });
}
