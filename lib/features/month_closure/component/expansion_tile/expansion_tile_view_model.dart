import 'dart:ui';

import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../../models/tax.dart';
import '../../../../support/styles/application_colors.dart';
import '../../models/expansion_item.dart';
import 'expansion_tile_view.dart';

class ExpansionTileViewModel extends ExpansionTileViewModelProtocol {
  bool? _isExpanded;

  final List<Tax> listOfItems;
  final double? dividends;
  final Localization l10n;

  ExpansionTileViewModel({
    this.dividends,
    bool? isSelected,
    required this.l10n,
    required this.listOfItems,
  });

  @override
  bool get isExpanded => _isExpanded ?? false;

  bool get _isNotExpense {
    return dividends == null ? false : true;
  }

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
  void onExpansionChanged(bool? isExpanded) {
    _isExpanded = isExpanded;
    notifyListeners();
  }

  @override
  Color get amountColor => _isNotExpense ? ApplicationColors.baseBlue01 : ApplicationColors.lightRed;
}
