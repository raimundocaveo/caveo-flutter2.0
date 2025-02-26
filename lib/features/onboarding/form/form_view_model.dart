import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../models/zip_code_query_model.dart';
import '../../../shared/models/myself_model.dart';
import '../../../support/enums/brazilian_states.dart';
import '../../../support/extensions/files_extension.dart';
import '../../../support/extensions/general_extensions.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/extensions/string_validations.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/document_picker.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/session_manager.dart';
import '../../../support/utils/zip_code_query.dart';
import '../components/answer_input/answer_input_view.dart';
import '../components/answer_input/answer_input_view_model.dart';
import '../components/dropdown_item/dropdown_item_view.dart';
import '../components/dropdown_item/dropdown_item_view_model.dart';
import '../components/terms_of_use/terms_of_use_view.dart';
import '../components/terms_of_use/terms_of_use_view_model.dart';
import '../components/zip_code_item/zip_code_item_view.dart';
import '../components/zip_code_item/zip_code_item_view_model.dart';
import '../models/onboarding_form.dart';
import '../models/question_form.dart';
import '../models/step_form.dart';
import '../use_cases/save_file_use_case.dart';
import '../use_cases/save_form_use_case.dart';
import '../use_cases/sign_document_use_case.dart';
import 'form_view_controller.dart';

class FormViewModel extends FormProtocol
    implements
        DropdownItemViewModelDelegate,
        AnswerInputViewModelDelegate,
        ZipCodeItemViewModelDelegate,
        TermsOfUseViewModelDelegate {
  double? _progressCount;
  final _companyOpeningProgress = 0.03;
  final _accountTransactionProgress = 0.10;
  late String _idempotencyKey;

  int _position = 0;

  bool _isDisabledButton = true;
  bool _isLoadingUploadFile = false;
  bool _isLoadingButton = false;
  bool _signTerm = false;

  bool _sendFile = false;

  String? nextQuestion;
  String? lastQuestion;
  String _lastId = '';
  String? previousQuestion;
  String _groupValue = 'não';
  String? _buttonLabel;
  String? _erroTextInput;

  TextInputFormatter zipCodeMask = MaskTextInputFormatter(mask: Constants.zipCodeMask, filter: {'0': RegExp(r'[0-9]')});

  late StepForm _currentStep;
  ZipCodeQueryModel? _address;
  QuestionForm? _anwser;
  bool _showDropdown = false;
  List<QuestionForm> filteredAnwser = [];
  final _controllerTextField = TextEditingController(text: '');

  final Myself profile;
  final Localization l10n;
  final OnboardingForm data;
  final ZipCodeQueryProtocol zipCodeQuery;
  final SaveFormUseCaseProtocol saveFormUseCase;
  final SaveFileUseCaseProtocol saveFileUseCase;
  final DocumentPickerProtocol documentPicker;
  final SignDocumentUseCaseProtocol signDocumentUseCase;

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
    required this.zipCodeQuery,
    required this.documentPicker,
    required this.saveFileUseCase,
    required this.saveFormUseCase,
    required this.signDocumentUseCase,
  }) {
    _idempotencyKey = _generateIdempotencyKey();
  }

  String _generateIdempotencyKey() {
    final userId = profile.userId ?? 'unknown';
    final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
    return userId + timestamp;
  }

  @override
  String get title => _currentStep.title;

  @override
  String get labelButton => _buttonLabel ?? l10n.formNextlabel;

  @override
  double get progressFormValue {
    var progress = 0.0;

    if ((_currentStep.progress?.isEmpty ?? true) || _currentStep.progress.isNullOrEmpty()) {
      progress = _progressCount ?? 0;
    } else {
      progress = double.parse(_currentStep.progress ?? '0');
    }

    return progress;
  }

  @override
  bool get isDisabledButton => _isDisabledButton;

  @override
  String get description => _currentStep.description;

  @override
  String get kind => _currentStep.kind;

  @override
  bool get isZipCodeField => _currentStep.label.contains(Constants.zipCodeType);

  @override
  bool get isLoadingButton => _isLoadingButton;

  @override
  String get label => _currentStep.label;

  @override
  String get imageLink => _currentStep.link ?? '';

  @override
  String? get bannerIconPath => _currentStep.iconPath;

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
      hasDropdown: _showDropdown,
      filteredQuestion: filteredAnwser,
      textController: _controllerTextField,
      dropdownItemViewModelDelegate: this,
    );
  }

  @override
  ZipCodeItemViewModelProtocol get zipCodeItemViewModel {
    return ZipCodeItemViewModel(
      errorText: _erroTextInput,
      zipCodeItemViewModelDelegate: this,
      textController: _controllerTextField,
      textInputFormatter: [zipCodeMask],
    );
  }

  @override
  void updateZipCode(String zipCode) {
    updateAnwser(zipCode);
  }

  @override
  void formSetup() {
    EventTrigger.triggerEvent(event: Event.iniciou_coleta_documentos);

    final question = data.formHeader.currentQuestion;
    _lastId = _firstStepForm.id;

    if (question.isNotEmpty) {
      _currentStep = data.form.firstWhere((element) => element.id == data.formHeader.currentQuestion);
    } else {
      _currentStep = _firstStepForm;
    }
    _initializeProgressCount();
  }

  @override
  void didTapNextFormStep() {
    _groupValue = '';
    //TODO : Funcionalidade por hora desativada
    //_zipCodeValidate();

    if (_isDisabledButton) return;

    _formVerifications();
    _incrementProgressCount();
  }

  @override
  void didTapNextGroupQuestion() {
    _fillingBannerAnswer();
    _formVerifications();
    _initializeProgressCount();
  }

  @override
  void didTapPreviousFormStep() {
    _lastId = _currentStep.previous ?? '';

    if (_currentStep.id == _firstStepForm.id) {
      onTapPreviousForm?.call();
    } else {
      _isDisabledButton = true;

      _currentStep = data.form.firstWhere((element) => element.id == _lastId);
      _controllerTextField.text = _currentStep.answer[0].response;

      _verifyImageHelper();
      notifyListeners();
    }

    _updateCurrentStep();
    _cleanAnwsers();
    _saveForm();
    _decrementProgressCount();
  }

  @override
  void updateAnwser(String? anwser) {
    if (_currentStep.kind != _multipleChoiceType) {
      _currentStep.answer.first.response = anwser ?? '';
      _anwser = _currentStep.answer.first;
    }
    _changeFormButton(anwser ?? '');
  }

  @override
  void changeRadioButton(String? value) {
    _groupValue = value ?? '';
  }

  @override
  void dropdownFilter(String searchQuery) {
    filteredAnwser.clear();

    if (searchQuery.isNotEmpty) {
      changeDropdownArea(true);

      filteredAnwser.addAll(
        _currentStep.answer.where((state) {
          final dropdownTextFormatted = state.label.accentRemoval();
          final searchedTextFormatted = searchQuery.accentRemoval();

          return dropdownTextFormatted.contains(searchedTextFormatted);
        }),
      );
    } else {
      filteredAnwser.addAll(_currentStep.answer);
    }

    notifyListeners();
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

  @override
  Future<void> didTapAnwser(int index) async {
    _position = index;
    _anwser = _currentStep.answer[index];
    nextQuestion = _anwser?.next;

    if (nextQuestion == _finalAddress) {
      _buttonLabel = l10n.formFinishedLabel;
    } else {
      _buttonLabel = l10n.formNextlabel;
    }

    if (_currentStep.kind != _fileType) {
      _isDisabledButton = false;
    } else {
      onTapSelectFile?.call();
    }

    _controllerTextField.text = _anwser?.label ?? '';

    changeDropdownArea(false);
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
            onFailure?.call(error);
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
            onFailure?.call(error);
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
            onFailure?.call(error);
          },
        );
        break;
    }

    onTapPreviousForm?.call();
  }

  StepForm get _firstStepForm => data.form.first;

  void _updateCurrentStep() {
    data.formHeader.currentQuestion = _currentStep.id;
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
        onFailure?.call(error.description);
      },
    );
  }

  void _saveForm() {
    if (_isDisabledButton) return;

    _isDisabledButton = true;
    saveFormUseCase.execute(
      form: data.toJson(),
      idempotencyKey: _idempotencyKey,
    );
  }

  void _getAddress() {
    _changeLoadingButton(true);

    return zipCodeQuery.getAddress(
      zipCode: _anwser?.response ?? '',
      success: (address) {
        _address = address;
        _formVerifications();
        _changeLoadingButton(false);
      },
      failure: (error) {
        _address = null;
        _formVerifications();
        _changeLoadingButton(false);
      },
    );
  }

  void _zipCodeValidate() {
    if (!isZipCodeField) return;

    final zipCode = _anwser?.response ?? '';
    _erroTextInput = zipCode.zipCodeValidation();
    notifyListeners();

    if (_erroTextInput != null) return;
    _getAddress();
  }

  void _stateFieldFilling() {
    if (_currentStep.kind != _dropdownType) return;

    if (_currentStep.label.contains(Constants.stateType)) {
      final state = BrazilianStates.getState.firstWhere(_predicateStateMatch);

      changeState(state.stateName);
    }
  }

  bool _predicateStateMatch(BrazilianStates state) {
    return state.stateAcronym == _address?.uf;
  }

  void _fillingAddressTextInput() {
    if (_address == null) return;

    _stateFieldFilling();

    if (_currentStep.kind != Constants.textType) return;

    final inputFormType = _currentStep.label;
    if (inputFormType.contains(Constants.cityType)) {
      _updateAddressFields(_address?.city);
    } else if (inputFormType.contains(Constants.districtType)) {
      _updateAddressFields(_address?.district);
    } else if (inputFormType.contains(Constants.streetType)) {
      _updateAddressFields(_address?.addressName);
    }
  }

  void _updateAddressFields(String? answer) {
    updateAnwser(answer);
    _controllerTextField.text = answer ?? '';
  }

  void _cleanAnwsers() {
    for (var i = 0; i < _currentStep.answer.length; i++) {
      _currentStep.answer[i].response = '';
    }
  }

  void _formVerifications() {
    if (_currentStep.kind == _multipleChoiceType || _currentStep.kind == _dropdownType) {
      final label = _currentStep.answer[_position].label;
      _cleanAnwsers();
      _currentStep.answer[_position].response = label;
    }
    nextQuestion = _anwser?.next ?? _firstStepForm.answer.first.next;

    _checkFormClose();
    _changeCurrentFormStep();

    _saveForm();
    _fillingPasswordTextInput();
    _fillingCrmTextInput();
    _fillingDropdownMenu();
    _fillingCompanyReason();

    _sendFile = false;

    _fillingHelper();
    _fillingAddressTextInput();
    notifyListeners();
  }

  void _fillingCompanyReason() {
    if (_currentStep.kind == 'corporate_reason') {
      updateAnwser('${SessionManager.instance.user?.name?.toUpperCase()} LTDA');
    }
  }

  void _fillingBannerAnswer() {
    if (_currentStep.kind == Constants.bannerStart || _currentStep.kind == Constants.bannerEnd) {
      updateAnwser('');
    }
  }

  void _changeCurrentFormStep() {
    if (data.form.isNull()) return;

    _currentStep = data.form.firstWhere(_predicateSameQuestion);
    _currentStep.previous = _lastId;
    _lastId = _currentStep.id;
    data.formHeader.currentQuestion = nextQuestion ?? 'end';
  }

  bool _predicateSameQuestion(StepForm stepForm) {
    return stepForm.id == nextQuestion;
  }

  void _checkFormClose() {
    if (nextQuestion != _finalAddress) return;

    data.formHeader.currentQuestion = _finalAddress;
    _saveForm();

    onTapCloseForm?.call(_currentStep.feedback ?? '', profile);
  }

  void _fillingCrmTextInput() {
    if (_currentStep.kind == _crmType) {
      _controllerTextField.text = profile.crm ?? '';
      updateAnwser(profile.crm);
    } else {
      _controllerTextField.clear();
    }
  }

  void _fillingPasswordTextInput() {
    if (_currentStep.kind != _passwordType) return;

    updateAnwser('');
    _isDisabledButton = false;
    notifyListeners();
  }

  void _fillingDropdownMenu() {
    if (_currentStep.kind != _dropdownType) return;

    dropdownFilter('');
  }

  void _fillingHelper() {
    if (_currentStep.kind != 'image_helper') return;

    updateAnwser('');
  }

  void _changeLoadingUpload(bool isLoading) {
    _isLoadingUploadFile = isLoading;
    notifyListeners();
  }

  void _changeFormButton(String anwser) {
    _isDisabledButton = anwser.isEmpty;
    _verifyImageHelper();
    notifyListeners();
  }

  void _verifyImageHelper() {
    if (_currentStep.kind != Constants.imageHelperType) return;
    _isDisabledButton = false;
  }

  void _changeLoadingButton(bool isLoading) {
    _isLoadingButton = isLoading;
    notifyListeners();
  }

  void _initializeProgressCount() {
    if (_isOldVersionAccountTransactionForm) {
      _progressCount = _accountTransactionProgress;
    } else if (_isOldVersionCompanyOpeningForm) {
      _progressCount = _companyOpeningProgress;
    } else {
      final progress = _currentStep.progress ?? _companyOpeningProgress.toString();
      _progressCount = double.tryParse(progress);
    }
  }

  void _incrementProgressCount() {
    var count = _progressCount ?? 0;

    if (count < 1) {
      if (_isOldVersionAccountTransactionForm) {
        count = count + _accountTransactionProgress;
      } else if (_isOldVersionCompanyOpeningForm) {
        count = count + _companyOpeningProgress;
      }
      _progressCount = count;
      notifyListeners();
    }
  }

  void _decrementProgressCount() {
    var count = _progressCount ?? 0;

    if ((count > _accountTransactionProgress || count > _companyOpeningProgress) && count <= 1) {
      if (_isOldVersionAccountTransactionForm) {
        count = count - _accountTransactionProgress;
      } else if (_isOldVersionCompanyOpeningForm) {
        count = count - _companyOpeningProgress;
      }
      _progressCount = count;
      notifyListeners();
    }
  }

  bool get _isOldVersionAccountTransactionForm {
    const accountTransactionFormType = 0;
    const accountTransactionTreeVersion = 21;
    final currentTreeVersion = int.parse(data.formHeader.version.replaceAll('.', ''));
    final isAccountTransaction = data.formHeader.type == accountTransactionFormType;
    final isFormOldVersion = currentTreeVersion < accountTransactionTreeVersion;

    return isAccountTransaction && isFormOldVersion;
  }

  bool get _isOldVersionCompanyOpeningForm {
    const companyOpeningFormType = 1;
    const companyOpeningTreeVersion = 30;
    final currentTreeVersion = int.parse(data.formHeader.version.replaceAll('.', ''));
    final isCompanyOpening = data.formHeader.type == companyOpeningFormType;
    final isFormOldVersion = currentTreeVersion < companyOpeningTreeVersion;

    return isCompanyOpening && isFormOldVersion;
  }

  @override
  void didTapShowFullSizeImage() {
    onTapFullSizeImage?.call(_currentStep.link ?? '');
  }

  @override
  TermsOfUseViewModelProtocol get termsOfUseViewModel {
    return TermsOfUseViewModel(
      delegate: this,
      signTerm: _signTerm,
      stepForm: _currentStep,
      signDocumentUseCase: signDocumentUseCase,
      onFailure: (error) => onFailure?.call(error),
    );
  }

  @override
  void didTapAcceptTermsOfUse() {
    _signTerm = true;

    didTapAnwser(0);
    didTapNextFormStep();
  }

  @override
  void didTapPreviousTermsForm() {
    _signTerm = false;

    didTapPreviousFormStep();
  }

  @override
  void setActiveButton() {
    if (_currentStep.kind == Constants.imageHelperType) {
      _isDisabledButton = false;
      notifyListeners();
    }
  }
}
