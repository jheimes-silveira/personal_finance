import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class UtilFormatters {
  static final _currencyFormat = NumberFormat.currency(
    locale: 'pt_BR',
    symbol: 'R\$ ',
    decimalDigits: 2,
  );

  static final _numberFormat = NumberFormat.decimalPattern('pt_BR');

  /// Formata um valor monetário para exibição
  static String formatCurrency(double value) {
    return 'R\$ ${value.toStringAsFixed(2)}';
  }

  /// Formata um valor monetário para exibição sem o símbolo da moeda
  static String formatCurrencyWithoutSymbol(double value) {
    return _numberFormat.format(value);
  }

  /// Converte uma string formatada em moeda para um valor double
  static double parseCurrency(String value) {
    if (value.isEmpty) return 0;
    return double.parse(value.replaceAll(RegExp(r'[^\d]'), ''));
  }

  /// Formata um valor para exibição com máscara de moeda
  static String formatCurrencyMask(String value) {
    if (value.isEmpty) return '';

    // Remove todos os caracteres não numéricos
    String cleanValue = value.replaceAll(RegExp(r'[^\d]'), '');

    // Se não houver valor, retorna vazio
    if (cleanValue.isEmpty) return '';

    // Converte para double e formata
    double numericValue = double.parse(cleanValue) / 100;
    return _currencyFormat.format(numericValue);
  }

  /// Filtro para TextField de moeda
  static TextInputFormatter get currencyInputFormatter {
    return TextInputFormatter.withFunction((oldValue, newValue) {
      if (newValue.text.isEmpty) {
        return newValue;
      }

      // Remove todos os caracteres não numéricos
      String cleanValue = newValue.text.replaceAll(RegExp(r'[^\d]'), '');

      // Se não houver valor, retorna vazio
      if (cleanValue.isEmpty) {
        return const TextEditingValue(
          text: '',
          selection: TextSelection.collapsed(offset: 0),
        );
      }

      // Converte para double e formata
      double numericValue = double.parse(cleanValue) / 100;
      String formattedValue = _currencyFormat.format(numericValue);

      // Calcula a posição do cursor
      int cursorPosition = formattedValue.length;
      if (oldValue.text.isNotEmpty) {
        // Mantém a posição do cursor relativa ao final do número
        int oldLength = oldValue.text.replaceAll(RegExp(r'[^\d]'), '').length;
        int newLength = cleanValue.length;
        if (newLength > oldLength) {
          cursorPosition = formattedValue.length;
        } else if (newLength < oldLength) {
          cursorPosition = formattedValue.length - 1;
        }
      }

      return TextEditingValue(
        text: formattedValue,
        selection: TextSelection.collapsed(offset: cursorPosition),
      );
    });
  }

  /// Formata um número para exibição
  static String formatNumber(double value) {
    return value.toStringAsFixed(2);
  }

  /// Converte uma string formatada em número para um valor double
  static double parseNumber(String value) {
    if (value.isEmpty) return 0.0;

    // Remove todos os caracteres não numéricos exceto ponto e vírgula
    String cleanValue = value.replaceAll(RegExp(r'[^\d,.]'), '');

    // Substitui a vírgula por ponto para conversão
    cleanValue = cleanValue.replaceAll(',', '.');

    return double.tryParse(cleanValue) ?? 0.0;
  }

  /// Filtro para TextField de número
  static TextInputFormatter get numberInputFormatter {
    return TextInputFormatter.withFunction((oldValue, newValue) {
      if (newValue.text.isEmpty) {
        return newValue;
      }

      // Remove todos os caracteres não numéricos exceto ponto e vírgula
      String cleanValue = newValue.text.replaceAll(RegExp(r'[^\d,.]'), '');

      // Garante que só há uma vírgula
      if (cleanValue.split(',').length > 2) {
        final parts = cleanValue.split(',');
        cleanValue =
            '${parts.sublist(0, parts.length - 1).join('')},${parts.last}';
      }

      return TextEditingValue(
        text: cleanValue,
        selection: TextSelection.collapsed(offset: cleanValue.length),
      );
    });
  }

  static String formatCurrencyDecimal(double value) {
    return 'R\$ ${value.toStringAsFixed(2)}';
  }

  static String formatPercent(double value) {
    return '${value.toStringAsFixed(2)}%';
  }
}
