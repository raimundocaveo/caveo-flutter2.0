import 'dart:ui';

import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../../models/tax.dart';
import '../../../../support/styles/application_colors.dart';
import '../../models/expansion_item.dart';
import 'expansion_tile_view.dart';

class ExpansionTileViewModel extends ExpansionTileViewModelProtocol {
  bool? _isSelected;
  bool? _isExpanded;

  final List<Tax> listOfItems;
  final double? dividends;
  final Localization l10n;

  ExpansionTileViewModel({
    this.dividends,
    bool? isSelected,
    required this.l10n,
    required this.listOfItems,
  }) : _isSelected = isSelected;

  @override
  bool get isSelected => _isSelected ?? false;

  @override
  bool get isExpanded => _isExpanded ?? false;

  @override
  List<ExpansionItem> get items {
    final items = listOfItems
        .map(
          (tax) => ExpansionItem(type: tax.type, value: tax.value),
        )
        .toList();

    if (_isNotExpense) {
      items.add(
        ExpansionItem(type: l10n.profitLabel, value: dividends ?? 0),
      );
    }

    return items;
  }

  @override
  int didUpdateSelection(bool? isSelected) {
    _isSelected = isSelected;

    return _isNotExpense ? 2 : 1;
  }

  @override
  void onExpansionChanged(bool? isExpanded) {
    _isExpanded = isExpanded;
    notifyListeners();
  }

  bool get _isNotExpense {
    return dividends == null ? false : true;
  }

  @override
  Color get amountColor => _isNotExpense ? ApplicationColors.baseBlue01 : ApplicationColors.lightRed;
}
