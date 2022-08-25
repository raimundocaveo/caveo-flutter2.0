import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

import '../../../../models/tax.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/extensions/string_formatter.dart';
import 'tax_item_view.dart';

class TaxItemViewModel extends TaxItemViewModelProtocol {
  final Tax _tax;

  TaxItemViewModel({@required Tax tax}) : _tax = tax;

  @override
  Tax get tax => _tax;

  @override
  String get name => _tax.issuer;

  @override
  String get date => _tax.deadline.fromDateFormatted();

  @override
  String get value => _tax.value.toMoney();

  @override
  String get status => _tax.statusName;

  @override
  Color get statusColor => _tax.statusColor;
}
