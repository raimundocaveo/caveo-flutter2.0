import '../../../../shared/models/tipo_model.dart';
import 'type_selector_item_view.dart';

abstract class TypeSelectorItemViewModelDelegate {
  void didTapTypeItem(Tipo type);
}

class TypeSelectorItemViewModel extends TypeSelectorItemViewModelProtocol {
  final Tipo type;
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
