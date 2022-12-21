import '../../../../models/tax.dart';
import '../../models/expansion_item.dart';
import 'expansion_tile_view.dart';

class ExpansionTileViewModel extends ExpansionTileViewModelProtocol {
  bool? _isSelected;
  bool? _isExpanded;

  final List<Tax> listOfItems;
  final double? dividends;

  ExpansionTileViewModel({
    this.dividends,
    bool? isSelected,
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
        ExpansionItem(type: 'Pró-Labore', value: dividends ?? 0),
      );
    }

    return items;
  }

  @override
  int didUpdateSelection(bool? isSelected) {
    final typeTile = dividends == null ? 1 : 2;
    _isSelected = isSelected;

    return typeTile;
  }

  @override
  void onExpansionChanged(bool? isExpanded) {
    _isExpanded = isExpanded;
    notifyListeners();
  }

  bool get _isNotExpense {
    return dividends == null ? false : true;
  }
}
