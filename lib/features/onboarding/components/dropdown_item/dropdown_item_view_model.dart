import 'package:flutter/widgets.dart';

import '../../models/question_form.dart';
import 'dropdown_item_view.dart';

abstract class DropdownItemViewModelDelegate {
  void changeDropdownArea(bool hasDropdown);
  void changeState(String selectedState);
  void dropdownFilter(String searchQuery);
}

class DropdownItemViewModel extends DropdownItemViewModelProtocol {
  final bool hasDropdown;
  final List<QuestionForm> filteredQuestion;
  final TextEditingController textController;
  final DropdownItemViewModelDelegate dropdownItemViewModelDelegate;

  DropdownItemViewModel({
    required this.hasDropdown,
    required this.textController,
    required this.filteredQuestion,
    required this.dropdownItemViewModelDelegate,
  });

  @override
  bool get hasDropdownArea => hasDropdown;

  @override
  int get stateListLenght => filteredQuestion.length;

  @override
  TextEditingController get textEditingController => textController;

  @override
  String stateName(int stateIndex) {
    return filteredQuestion[stateIndex].label;
  }

  @override
  void filterInput(String searchQuery) {
    dropdownItemViewModelDelegate.dropdownFilter(searchQuery);
  }

  @override
  void changeState(int stateIndex) {
    dropdownItemViewModelDelegate.changeState(filteredQuestion[stateIndex].label);
  }

  @override
  void changeDropdownArea(bool hasDropdown) {
    dropdownItemViewModelDelegate.changeDropdownArea(hasDropdown);
  }
}
