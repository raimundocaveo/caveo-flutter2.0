import '../../../../shared/models/model.dart';
import 'type_selector_item_view.dart';

abstract class TypeSelectorItemViewModelDelegate<T> {
  void didTapTypeItem(T type);
}

class TypeSelectorItemViewModel<T extends BaseType> extends TypeSelectorItemViewModelProtocol {
  final BaseType type;
  final TypeSelectorItemViewModelDelegate dropdownItemViewModelDelegate;

  TypeSelectorItemViewModel({required this.type, required this.dropdownItemViewModelDelegate});

  @override
  String get iconPath => type.iconPath;

  @override
  String get title => type.description ?? '';

  @override
  void didTapTypeItem() {
    dropdownItemViewModelDelegate.didTapTypeItem(type);
  }
}
