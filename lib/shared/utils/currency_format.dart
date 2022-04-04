import 'package:intl/intl.dart';

class CurrencyFormat {
  static String money(double number) {
    final f = NumberFormat.currency(locale: "pt-br", symbol: "R\$", decimalDigits: 2);
    return f.format(number);
  }
}