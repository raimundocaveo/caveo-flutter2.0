import 'package:flutter/widgets.dart';

import '../../models/question_form.dart';
import 'dropdown_item_view.dart';

abstract class DropdownItemViewModelDelegate {
  void changeDropdownArea(bool value);
  void changeState(String state);
  void dropdownFilter(String anwser);
}

class DropdownItemViewModel extends DropdownItemViewModelProtocol {
  final List<QuestionForm> filteredQuestion;
  final TextEditingController textController;
  final DropdownItemViewModelDelegate dropdownItemViewModelDelegate;

  DropdownItemViewModel({
    required this.showDropdown,
    required this.textController,
    required this.filteredQuestion,
    required this.dropdownItemViewModelDelegate,
  });

  @override
  final bool showDropdown;

  @override
  int get stateListLenght => filteredQuestion.length;

  @override
  TextEditingController get controller => textController;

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
  void changeDropdownArea(bool value) {
    dropdownItemViewModelDelegate.changeDropdownArea(value);
  }
}
