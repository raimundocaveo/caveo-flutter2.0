import 'package:flutter/foundation.dart';

import '../../../../models/total.dart';
import '../../../../support/extensions/double_formatter.dart';
import 'month_tax_total_view.dart';

class MonthTaxTotalViewModel extends MonthTaxTotalViewModelProtocol {
  Total total;

  MonthTaxTotalViewModel({@required this.total});

  @override
  String get cents => ',${total.value.moneyCents()}';

  @override
  String get value => total.value.toMoney();

  @override
  String get currency => total.currency;
}
