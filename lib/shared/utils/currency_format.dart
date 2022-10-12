import 'package:intl/intl.dart';

class CurrencyFormat {
  static String? money(double? number) {
    if (number != null) {
      final f = NumberFormat.currency(locale: 'pt-br', symbol: 'R\$', decimalDigits: 2);
      return f.format(number);
    }
  }

  static double removeCurrencyPattern(String value) {
    return double.tryParse(value.replaceRange(0, 3, '').replaceAll('.', '').replaceAll(',', '.')) ?? 0;
  }
}
