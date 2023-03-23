import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../shared/models/myself_model.dart';
import '../../../support/extensions/files_extension.dart';
import '../../../support/utils/document_picker.dart';
import '../components/answer_input/answer_input_view.dart';
import '../components/answer_input/answer_input_view_model.dart';
import '../models/onboarding_form.dart';
import '../models/question_form.dart';
import '../models/step_form.dart';
import '../use_cases/save_file_use_case.dart';
import '../use_cases/save_form_use_case.dart';
import 'form_view_controller.dart';

class FormViewModel extends FormProtocol implements AnswerInputViewModelDelegate {
  int _stepNumber = 0;
  int _position = 0;

  bool _isDisabledButton = true;
  bool _isLoadingUploadFile = false;
  bool _sendFile = false;

  String? nextQuestion;
  String? lastQuestion;
  String lastId = '';
  String? previousQuestion;
  String _groupValue = 'não';
  String _labelButton = 'Próximo';

  StepForm? _currentStep;
  QuestionForm? _anwser;
  final _controllerTextField = TextEditingController(text: '');

  final Myself profile;
  final OnboardingForm data;
  final SaveFormUseCaseProtocol saveFormUseCase;
  final SaveFileUseCaseProtocol saveFileUseCase;
  final DocumentPickerProtocol documentPicker;

  FormViewModel({
    required this.data,
    required this.profile,
    required this.documentPicker,
    required this.saveFileUseCase,
    required this.saveFormUseCase,
  });
  @override
  String get title => _currentStep?.title ?? '';

  @override
  String get labelButton => _labelButton;

  @override
  double get progressFormValue => (100 / (data.form.length - _stepNumber)) * 0.1;

  @override
  bool get isDisabledButton => _isDisabledButton;

  @override
  String get description => _currentStep?.description ?? '';

  @override
  String get kind => _currentStep?.kind ?? 'text';

  @override
  AnswerInputViewModelProtocol get answerInputViewModel {
    return AnswerInputViewModel(
      groupValue: _groupValue,
      hasSendFile: _sendFile,
      isLoadingUploadFile: _isLoadingUploadFile,
      answerInputViewModelDelegate: this,
      textController: _controllerTextField,
      questionForm: _currentStep?.answer ?? [],
    );
  }

  StepForm get firstStepForm => data.form.first;

  QuestionForm get firstQuestion => firstStepForm.answer.first;

  @override
  void formSetup() {
    final question = data.currentQuestion ?? '';
    lastId = firstStepForm.id;

    if (question.isNotEmpty) {
      _currentStep = data.form.firstWhere((element) => element.id == data.currentQuestion);
      lastId = _currentStep?.previous ?? '';
    } else {
      _currentStep = firstStepForm;
    }
  }

  void _saveForm() {
    saveFormUseCase.execute(
      form: data.toJson(),
      success: () {},
      failure: (error) {},
    );
  }

  @override
  void didTapNextFormStep() {
    _groupValue = '';
    if (!_isDisabledButton) {
      if (_currentStep?.kind == 'multiple_choice') {
        final label = _currentStep?.answer[_position].label;

        _currentStep?.answer[_position].response = label ?? '';
      }

      nextQuestion = _anwser?.next ?? data.form.first.answer.first.next;

      if (nextQuestion == 'end') {
        data.currentQuestion = 'end';
        _saveForm();
        onTapCloseForm?.call(_currentStep?.feedback ?? '');
        return;
      }

      _currentStep = data.form.firstWhere((element) => element.id == nextQuestion);

      _currentStep?.previous = lastId;
      lastId = _currentStep?.id ?? '';
      data.currentQuestion = nextQuestion;

      _saveForm();

      _isDisabledButton = true;

      if (_currentStep?.kind == 'password') {
        updateAnwser('');
      }

      if (_currentStep?.kind == 'crm') {
        _controllerTextField.text = profile.crm ?? '';
        updateAnwser(profile.crm);
      }

      if (_currentStep?.kind != 'crm') {
        _controllerTextField.clear();
      }

      _stepNumber++;
      _sendFile = false;

      notifyListeners();
    }
  }

  @override
  void didTapPreviousFormStep() {
    lastId = _currentStep?.previous ?? '';
    if (lastId.isEmpty) {
      lastId = 'question_2';
    }
    if (lastId == 'question_2' && _currentStep?.id != 'question_3') {
      onTapPreviousForm?.call();
    } else {
      lastId = _currentStep?.previous ?? '';
      _isDisabledButton = true;

      _currentStep = data.form.firstWhere((element) => element.id == lastId);
      _controllerTextField.text = _currentStep?.answer[0].response ?? '';

      _stepNumber--;
      notifyListeners();
    }
  }

  @override
  void updateAnwser(String? anwser) {
    if (_currentStep?.kind != 'multiple_choice') {
      _currentStep?.answer[0].response = anwser ?? '';
      _anwser = _currentStep?.answer[0];
    }

    _isDisabledButton = false;
    notifyListeners();
  }

  @override
  void changeRadioButton(String? value) {
    _groupValue = value ?? '';
  }

  @override
  Future<void> didTapAnwser(int index) async {
    _position = index;
    _anwser = _currentStep?.answer[index];
    nextQuestion = _anwser?.next;

    if (nextQuestion == 'end') {
      _labelButton = 'Finalizar';
    } else {
      _labelButton = 'Próximo';
    }

    if (_currentStep?.kind == 'file') {}
    _isDisabledButton = true;

    if (_currentStep?.kind == 'file') {
      onTapSelectFile?.call();
    }

    notifyListeners();
  }

  void _saveFile(String base64) {
    saveFileUseCase.execute(
      base64: base64,
      nameFile: _anwser?.label ?? '',
      success: (link) {
        _isDisabledButton = false;
        _anwser?.response = link;
        _sendFile = true;
        _changeLoadingUpload(false);
      },
      failure: (error) {
        // TODO : Implementar caso de falha ao salvar formulario
      },
    );
  }

  @override
  void selectFileSource(FileSource source) {
    switch (source) {
      case FileSource.gallery:
        documentPicker.getPhotoByImageSource(
          imageSource: ImageSource.gallery,
          success: (file) {
            _saveFile(file.fileToBase64WithPrefix);
            _changeLoadingUpload(true);
          },
          failure: (error) {
            //TODO : Implementar caso de falha ao obter arquivo
          },
        );
        break;
      case FileSource.camera:
        documentPicker.getPhotoByImageSource(
          imageSource: ImageSource.camera,
          success: (file) {
            _saveFile(file.fileToBase64WithPrefix);
            _changeLoadingUpload(true);
          },
          failure: (error) {
            //TODO : Implementar caso de falha ao obter arquivo
          },
        );
        break;
      case FileSource.documents:
        documentPicker.getLocalFiles(
          success: (file) {
            _saveFile(file.fileToBase64WithPrefix);
            _changeLoadingUpload(true);
          },
          failure: (error) {
            //TODO : Implementar caso de falha ao obter arquivo
          },
        );
        break;
    }

    onTapPreviousForm?.call();
  }

  void _changeLoadingUpload(bool isLoading) {
    _isLoadingUploadFile = isLoading;
    notifyListeners();
  }
}
