import 'package:intl/intl.dart';

extension DoubleFormatter on double {
  String moneyCents() {
    final decimalPart = toStringAsFixed(2).split('.')[1];

    if (decimalPart.length == 1) return '$decimalPart' '0';

    return decimalPart;
  }

  String toMoneyWithoutNameAndDecimals() {
    return NumberFormat.simpleCurrency(
      locale: 'pt_BR',
      name: '',
    ).format(this).split(',')[0];
  }

  String toMoney() {
    return NumberFormat.simpleCurrency(locale: 'pt_BR').format(this);
  }

  // String shortMoney() {}

  String toMoneyWithoutName() {
    return NumberFormat.simpleCurrency(locale: 'pt_BR', name: '').format(this);
  }
}
