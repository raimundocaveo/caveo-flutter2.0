import 'package:flutter/widgets.dart';

import '../../models/question_form.dart';
import 'dropdown_item_view.dart';

abstract class DropdownItemViewModelDelegate {
  void changeDropDownArea(bool value);
  void changeState(String state);
  void dropdownFilter(String anwser);
}

class DropdownItemViewModel extends DropdownItemViewModelProtocol {
  final bool showDropdown;
  final List<QuestionForm> filteredQuestion;
  final TextEditingController textController;
  final DropdownItemViewModelDelegate dropdownItemViewModelDelegate;

  DropdownItemViewModel({
    required this.dropdownItemViewModelDelegate,
    required this.showDropdown,
    required this.textController,
    required this.filteredQuestion,
  });

  @override
  TextEditingController get controller => textController;

  @override
  String stateName(int index) {
    return filteredQuestion[index].label;
  }

  @override
  void filterInput(String searchQuery) {
    dropdownItemViewModelDelegate.dropdownFilter(searchQuery);
  }

  @override
  int get listStateLenght => filteredQuestion.length;

  @override
  void changeState(String state) {
    dropdownItemViewModelDelegate.changeState(state);
  }

  @override
  void changeDropDownArea(bool value) {
    dropdownItemViewModelDelegate.changeDropDownArea(value);
  }

  @override
  bool get showArea => showDropdown;
}
