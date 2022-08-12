import 'package:flutter/widgets.dart';

import '../../../../models/month_taxes_simple.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/extensions/string_formatter.dart';
import 'month_item_view.dart';

class MonthItemViewModel extends MonthItemViewModelProtocol {
  final MonthTaxesSimple monthTaxes;

  MonthItemViewModel({@required this.monthTaxes});

  @override
  String get year => monthTaxes.year.toString();

  @override
  String get monthName => monthTaxes.monthName.capitalized();

  @override
  String get value => monthTaxes.total.toMoney();

  @override
  MonthTaxesSimple get month => monthTaxes;

  @override
  Color get statusColor => monthTaxes.statusColor;
}
