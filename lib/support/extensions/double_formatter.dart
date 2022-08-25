import 'package:intl/intl.dart';

extension DoubleFormatter on double {
  String moneyCents() {
    final decimalPart = (this - truncate()).toInt() * 100;

    if (decimalPart < 10) return '0$decimalPart';

    return toString();
  }

  String toMoneyWithoutNameAndDecimals() {
    return NumberFormat.simpleCurrency(locale: 'pt_BR', name: '', decimalDigits: 0).format(this);
  }

  String toMoney() {
    return NumberFormat.simpleCurrency(locale: 'pt_BR').format(this);
  }

  String toMoneyWithoutName() {
    return NumberFormat.simpleCurrency(locale: 'pt_BR', name: '').format(this);
  }
}
