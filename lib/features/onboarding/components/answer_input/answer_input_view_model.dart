import 'package:flutter/src/widgets/editable_text.dart';

import '../../models/question_form.dart';
import 'answer_input_view.dart';

abstract class AnswerInputViewModelDelegate {
  void didTapAnwser(int index);
  void updateAnwser(String anwser);
  void changeRadioButton(String? value);
}

class AnswerInputViewModel extends AnswerInputViewModelProtocol {
  final List<QuestionForm> questionForm;
  final TextEditingController textController;
  final AnswerInputViewModelDelegate answerInputViewModelDelegate;

  AnswerInputViewModel({
    required this.hasSendFile,
    required this.groupValue,
    required this.questionForm,
    required this.textController,
    required this.isLoadingUploadFile,
    required this.answerInputViewModelDelegate,
  });

  @override
  TextEditingController get controller => textController;

  @override
  final String groupValue;

  @override
  final bool hasSendFile;

  @override
  final bool isLoadingUploadFile;

  @override
  String get hintText => questionForm.first.label;

  @override
  String? get inputErrorText => null;

  @override
  int get listLenght => questionForm.length;

  @override
  void updateAnwser(String anwser) {
    answerInputViewModelDelegate.updateAnwser(anwser);
  }

  @override
  void didTapAnwser(int index) {
    answerInputViewModelDelegate.didTapAnwser(index);
  }

  @override
  void radioChange(String? value) {
    answerInputViewModelDelegate.changeRadioButton(value);
  }

  @override
  String questionLabel(int index) {
    return questionForm[index].label;
  }
}
