import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';
import 'package:image_picker/image_picker.dart';

import '../../../shared/models/myself_model.dart';
import '../../../support/extensions/files_extension.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/utils/document_picker.dart';
import '../components/answer_input/answer_input_view.dart';
import '../components/answer_input/answer_input_view_model.dart';
import '../components/dropdown_item/dropdown_item_view.dart';
import '../components/dropdown_item/dropdown_item_view_model.dart';
import '../models/onboarding_form.dart';
import '../models/question_form.dart';
import '../models/step_form.dart';
import '../use_cases/save_file_use_case.dart';
import '../use_cases/save_form_use_case.dart';
import 'form_view_controller.dart';

class FormViewModel extends FormProtocol implements DropdownItemViewModelDelegate, AnswerInputViewModelDelegate {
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
  String? _labelButton;

  late StepForm _currentStep;
  QuestionForm? _anwser;
  bool _showDropdown = false;
  late List<QuestionForm> filteredAnwser = [];
  final _controllerTextField = TextEditingController(text: '');

  final Myself profile;
  final Localization l10n;

  final OnboardingForm data;
  final SaveFormUseCaseProtocol saveFormUseCase;
  final SaveFileUseCaseProtocol saveFileUseCase;
  final DocumentPickerProtocol documentPicker;

  final String _crmType = 'crm';
  final String _fileType = 'file';
  final String _finalAddress = 'end';
  final String _passwordType = 'password';
  final String _dropdownType = 'dropdown';
  final String _multipleChoiceType = 'multiple_choice';

  FormViewModel({
    required this.data,
    required this.l10n,
    required this.profile,
    required this.documentPicker,
    required this.saveFileUseCase,
    required this.saveFormUseCase,
  });
  @override
  String get title => _currentStep.title;

  @override
  String get labelButton => _labelButton ?? l10n.formNextlabel;

  @override
  double get progressFormValue => (100 / (data.form.length - _stepNumber)) * 0.1;

  @override
  bool get isDisabledButton => _isDisabledButton;

  @override
  String get description => _currentStep.description;

  @override
  String get kind => _currentStep.kind;

  @override
  AnswerInputViewModelProtocol get answerInputViewModel {
    return AnswerInputViewModel(
      groupValue: _groupValue,
      hasSendFile: _sendFile,
      answerInputViewModelDelegate: this,
      textController: _controllerTextField,
      questionForm: _currentStep.answer,
      isLoadingUploadFile: _isLoadingUploadFile,
    );
  }

  @override
  DropdownItemViewModelProtocol get dropdownItemViewModel {
    return DropdownItemViewModel(
      showDropdown: _showDropdown,
      filteredQuestion: filteredAnwser,
      textController: _controllerTextField,
      dropdownItemViewModelDelegate: this,
    );
  }

  StepForm get firstStepForm => data.form.first;

  List<QuestionForm> get form => _currentStep.answer;

  @override
  void formSetup() {
    final question = data.currentQuestion ?? '';
    lastId = firstStepForm.id;

    if (question.isNotEmpty) {
      _currentStep = data.form.firstWhere((element) => element.id == data.currentQuestion);
      lastId = _currentStep.previous ?? '';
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
      if (_currentStep.kind == _multipleChoiceType || _currentStep.kind == _dropdownType) {
        final label = _currentStep.answer[_position].label;

        _currentStep.answer[_position].response = label;
      }

      nextQuestion = _anwser?.next ?? data.form.first.answer.first.next;

      if (nextQuestion == _finalAddress) {
        data.currentQuestion = _finalAddress;
        _saveForm();
        onTapCloseForm?.call(_currentStep.feedback ?? '');
        return;
      }

      _currentStep = data.form.firstWhere((element) => element.id == nextQuestion);

      _currentStep.previous = lastId;
      lastId = _currentStep.id;
      data.currentQuestion = nextQuestion;

      _saveForm();

      _isDisabledButton = true;

      if (_currentStep.kind == _passwordType) {
        updateAnwser('');
      }

      if (_currentStep.kind == _crmType) {
        _controllerTextField.text = profile.crm ?? '';
        updateAnwser(profile.crm);
      } else {
        _controllerTextField.clear();
      }

      if (_currentStep.kind == _dropdownType) {
        dropdownFilter('');
      }

      _stepNumber++;
      _sendFile = false;

      notifyListeners();
    }
  }

  @override
  void didTapPreviousFormStep() {
    const fisrtQuestionId = 'question_2';
    const secondQuestionId = 'question_3';

    lastId = _currentStep.previous ?? '';
    if (lastId.isEmpty) {
      lastId = fisrtQuestionId;
    }
    if (lastId == fisrtQuestionId && _currentStep.id != secondQuestionId) {
      onTapPreviousForm?.call();
    } else {
      lastId = _currentStep.previous ?? '';
      _isDisabledButton = true;

      _currentStep = data.form.firstWhere((element) => element.id == lastId);
      _controllerTextField.text = _currentStep.answer[0].response;

      _stepNumber--;
      notifyListeners();
    }
  }

  @override
  void updateAnwser(String? anwser) {
    if (_currentStep.kind != _multipleChoiceType) {
      _currentStep.answer[0].response = anwser ?? '';
      _anwser = _currentStep.answer[0];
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
    _anwser = _currentStep.answer[index];
    nextQuestion = _anwser?.next;

    if (nextQuestion == _finalAddress) {
      _labelButton = l10n.formFinishedLabel;
    } else {
      _labelButton = l10n.formNextlabel;
    }

    if (_currentStep.kind != _fileType) {
      _isDisabledButton = false;
    } else {
      onTapSelectFile?.call();
    }

    _controllerTextField.text = _anwser?.label ?? '';

    changeDropdownArea(false);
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

  @override
  void dropdownFilter(String searchedText) {
    filteredAnwser.clear();

    if (searchedText.isNotEmpty) {
      changeDropdownArea(true);

      filteredAnwser.addAll(
        _currentStep.answer.where((state) {
          final dropdowTextFormatted = state.label.toLowerCase().accentRemoval();
          final searchedTextFormatted = searchedText.toLowerCase().accentRemoval();

          return dropdowTextFormatted.contains(searchedTextFormatted);
        }),
      );
    } else {
      filteredAnwser.addAll(_currentStep.answer);
    }

    _isDisabledButton = true;
  }

  @override
  void changeState(String state) {
    final form = _currentStep.answer.firstWhere((question) => question.label == state);

    final anwserIndex = _currentStep.answer.indexOf(form);

    didTapAnwser(anwserIndex);
  }

  @override
  void changeDropdownArea(bool value) {
    _showDropdown = value;
    notifyListeners();
  }
}
