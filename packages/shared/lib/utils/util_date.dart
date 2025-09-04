import 'package:intl/intl.dart';

class UtilDate {
  /// Converte uma data para uma string no formato "MM/YYYY"
  ///
  /// [date] - A data a ser convertida
  /// Retorna uma string no formato "MM/YYYY"
  static String formatMonthYear(DateTime date) {
    return DateFormat('MMMM yyyy', 'pt_BR').format(date);
  }

  /// Converte uma data para uma string no formato "dd/MM/YYYY"
  ///
  /// [date] - A data a ser convertida
  /// Retorna uma string no formato "dd/MM/YYYY"
  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  /// Converte uma data para uma string no formato "dd/MM/YYYY HH:mm"
  ///
  /// [date] - A data a ser convertida
  /// Retorna uma string no formato "dd/MM/YYYY HH:mm"
  static String formatDateTime(DateTime date) {
    return DateFormat('dd/MM/yyyy HH:mm').format(date);
  }

  /// Retorna o primeiro dia do mês para uma data específica
  ///
  /// [date] - A data de referência
  /// Retorna uma DateTime representando o primeiro dia do mês
  static DateTime getFirstDayOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }

  /// Retorna o último dia do mês para uma data específica
  ///
  /// [date] - A data de referência
  /// Retorna uma DateTime representando o último dia do mês
  static DateTime getLastDayOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0);
  }

  /// Retorna a data atual
  ///
  /// Retorna uma DateTime representando a data atual
  static DateTime now() {
    return DateTime.now();
  }

  static String formatTime(DateTime date) {
    return DateFormat('HH:mm').format(date);
  }

  static DateTime parseDate(String date) {
    return DateFormat('dd/MM/yyyy').parse(date);
  }

  static DateTime parseDateTime(String date) {
    return DateFormat('dd/MM/yyyy HH:mm').parse(date);
  }
}
