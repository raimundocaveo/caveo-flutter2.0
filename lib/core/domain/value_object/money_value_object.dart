import '../../../support/extensions/double_formatter.dart';

class MoneyValueObject {
  final double _value;

  MoneyValueObject._(this._value);

  factory MoneyValueObject.create(double value) {
    return MoneyValueObject._(value);
  }

  String toMoney() {
    return _value.toMoney();
  }

  double getValue() {
    return _value;
  }
}
