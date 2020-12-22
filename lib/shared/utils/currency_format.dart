import 'package:intl/intl.dart';

class CurrencyFormat {
  static String money(double number) {
    final f = NumberFormat.currency(locale: "pt-br", symbol: "R\$");
    return f.format(number);
  }
}