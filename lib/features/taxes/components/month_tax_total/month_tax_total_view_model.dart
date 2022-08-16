import 'package:flutter/foundation.dart';

import '../../../../support/extensions/double_formatter.dart';
import 'month_tax_total_view.dart';

class MonthTaxTotalViewModel extends MonthTaxTotalViewModelProtocol {
  double total;

  MonthTaxTotalViewModel({@required this.total});

  @override
  String get cents => ',${total.moneyCents()}';

  @override
  String get value => total.toMoneyWithoutNameAndDecimals();

  @override
  String get currency => 'R\$';
}
