import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../../models/tax.dart';
import '../../../../support/utils/constants.dart';
import '../../models/expansion_item.dart';
import 'expansion_tile_view.dart';

class ExpansionTileViewModel extends ExpansionTileViewModelProtocol {
  bool? _isExpanded;

  final double rate;
  final double? dividends;
  final Localization l10n;
  final List<Tax> listOfItems;

  ExpansionTileViewModel({
    this.dividends,
    this.rate = 0.0,
    required this.l10n,
    required this.listOfItems,
  });

  @override
  bool get isExpanded => _isExpanded ?? false;

  @override
  bool get isNotExpense => dividends != null;

  @override
  List<ExpansionItem> get items {
    final items = listOfItems.map((tax) => ExpansionItem(type: tax.type, value: tax.value)).toList();

    if (isNotExpense) {
      items.add(ExpansionItem(type: Constants.profitLabel, value: dividends ?? 0));
      items.add(ExpansionItem(type: Constants.taxLabel, value: (-1 * rate)));
    }

    return items;
  }

  @override
  void onExpansionChanged(bool? isExpanded) {
    _isExpanded = isExpanded;
    notifyListeners();
  }
}
