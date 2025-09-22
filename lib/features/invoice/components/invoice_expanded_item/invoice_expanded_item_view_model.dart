import '../../models/expanded_item.dart';
import 'invoice_expanded_item_view.dart';

class InvoiceExpandedItemViewModel extends InvoiceExpandedItemViewModelProtocol {
  final String titleItem;
  final String iconPathItem;
  final List<ExpandedItem> items;

  InvoiceExpandedItemViewModel({
    required this.items,
    required this.titleItem,
    required this.iconPathItem,
  });

  @override
  String get iconPath => iconPathItem;

  @override
  String get title => titleItem;

  @override
  List<ExpandedItem> get expandedItem => items;

  @override
  String get amountItems {
    if (items.length == 1) return '';

    return items.length.toString();
  }
}
