import 'package:flutter/foundation.dart';

import '../../../../models/tax.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../../../support/utils/localize.dart';
import 'selectable_tax_item_view.dart';

class SelectableTaxItemViewModel extends SelectableTaxItemViewModelProtocol {
  final Tax _tax;
  bool _isSelected;

  SelectableTaxItemViewModel({@required Tax tax, bool isSelected})
      : _tax = tax,
        _isSelected = isSelected;

  @override
  int get taxId => _tax.id;

  @override
  String get name => _tax.issuer;

  @override
  String get date => _tax.deadline.fromDateFormatted();

  @override
  String get value => _tax.value.toMoney();

  @override
  String get status {
    if (isSelected) return Localize.instance.l10n.paid;
    return _tax.statusName;
  }

  @override
  bool get isSelected => _isSelected ?? false;

  @override
  void didUpdateSelection(bool isSelected) {
    _isSelected = isSelected;
    notifyListeners();
  }
}
