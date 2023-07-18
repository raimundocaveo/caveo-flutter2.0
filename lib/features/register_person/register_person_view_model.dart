import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../models/client.dart';
import '../../support/extensions/string_validations.dart';
import 'register_person_view_controller.dart';
import 'use_cases/get_zip_code_use_case.dart';
import 'use_cases/save_person_use_case.dart';

class RegisterPersonViewModel extends RegisterPersonProtocol {
  final String _physicalPerson = 'FISICA';
  String _cpf = '';
  String _zipCode = '';
  String _address = '';
  String _addressNumber = '';
  String _addressComplement = '';
  String _clientName = '';
  String _clientEmail = '';
  String? _clientSecondaryEmail;
  String _phoneNumber = '';
  String? _errorText;
  String? _secondErrorText;
  bool _isFinalStep = false;
  bool? _isLoading;
  int _currentStep = 0;
  bool _hasSecondaryEmail = false;

  final int _totalSteps = 8;

  final Localization l10n;
  final PageController pageControllerPageView;
  final GetZipCodeUseCaseProtocol getZipCodeUseCase;
  final SavePersonUseCaseProtocol savePersonUseCase;

  RegisterPersonViewModel({
    required this.l10n,
    required this.getZipCodeUseCase,
    required this.savePersonUseCase,
    required this.pageControllerPageView,
  });

  @override
  bool get hasSecondaryEmail => _hasSecondaryEmail;

  @override
  String? get secondTextFieldError => _secondErrorText;

  @override
  String? get errorTextField => _errorText;

  @override
  String? get cpf => _cpf;

  @override
  double get progress => (_currentStep + 1) / _totalSteps;

  @override
  String? get zipCode => _zipCode;

  @override
  String? get address => _address;

  @override
  String? get clientName => _clientName;

  @override
  String? get clientEmail => _clientEmail;

  @override
  String? get clientSecondaryEmail => _clientSecondaryEmail;

  @override
  String get addressNumber => _addressNumber;

  @override
  String? get addressComplement => _addressComplement;

  @override
  bool get isFinalStep => _isFinalStep;

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  PageController get pageController => pageControllerPageView;

  @override
  void updateCpf(String cpf) {
    _cpf = cpf;
  }

  @override
  void updateZipCode(String zipCode) {
    _zipCode = zipCode;
  }

  @override
  void updateAddress(String address) {
    _address = address;
  }

  @override
  void updateAddressNumber(String addressNumber) {
    _addressNumber = addressNumber;
  }

  @override
  void updateAddressComplement(String addressComplement) {
    _addressComplement = addressComplement;
  }

  @override
  void updateClientName(String clientName) {
    _clientName = clientName;
  }

  @override
  void updateClientEmail(String clientEmail) {
    _clientEmail = clientEmail;
  }

  @override
  void updateClientSecondaryEmail(String email) {
    _clientSecondaryEmail = email;
  }

  @override
  void updatePhoneNumber(String phoneNumber) {
    _phoneNumber = phoneNumber;
  }

  @override
  void didTapNextQuestion() {
    switch (_currentStep) {
      case 0:
        _validateCpf();
        _nextStep();
        break;
      case 1:
        _validateZipCode();
        if (_errorText == null) {
          _getZipCode();
        }
        break;
      case 2:
        _validateAddress();
        _nextStep();
        break;
      case 3:
        _validateAddressNumber();
        _nextStep();

        break;
      case 4:
        _nextStep();

        break;
      case 5:
        _validateClientName();
        _nextStep();
        break;
      case 6:
        _validateClientEmail();
        _validateSecondaryEmail();
        _nextStep(isFinalStep: true);
        break;
    }

    notifyListeners();
  }

  @override
  void didTapPreviousQuestion() {
    if (_currentStep <= 0) {
      onCloseForm?.call();
    }
    _errorText = null;
    _isFinalStep = false;
    if (_currentStep > 0) {
      _currentStep--;
    }

    pageControllerPageView.jumpToPage(_currentStep);
    notifyListeners();
  }

  @override
  void didTapSubmitForm() {
    _validateClientPhone();
    if (_errorText == null) {
      _savePerson();
    }
    notifyListeners();
  }

  @override
  Future<bool> didTapCloseForm() {
    onCloseForm?.call();
    return Future.value(false);
  }

  @override
  void toggleSecondaryEmail(bool isEnabled) {
    _hasSecondaryEmail = isEnabled;
    if (isEnabled) {
      _clientSecondaryEmail = '';
    } else {
      _clientSecondaryEmail = null;
    }
    notifyListeners();
  }

  void _nextStep({bool? isFinalStep}) {
    if (_errorText != null || _secondErrorText != null) return;
    _currentStep++;
    pageControllerPageView.jumpToPage(_currentStep);
    _isFinalStep = isFinalStep ?? false;
  }

  List<String> get _getExtraEmails {
    final email = _clientSecondaryEmail;
    if (email == null) return [];

    return [email];
  }

  void _getZipCode() {
    _changeLoadingStatus(true);
    getZipCodeUseCase.execute(
      zipCode: _zipCode,
      success: (zipCode) {
        _address = '${zipCode.description} ${zipCode.neighborhood}';
        _changeLoadingStatus(false);
        _nextStep();
      },
      failure: (error) {
        _changeLoadingStatus(false);
        _nextStep();
      },
    );
  }

  void _savePerson() {
    _changeLoadingStatus(true);

    final client = Client(
      personKind: _physicalPerson,
      name: _clientName,
      documentNumber: _cpf.removeSpecialCharacters,
      zipCode: _zipCode.removeSpecialCharacters,
      street: _address,
      number: _addressNumber,
      complement: _addressComplement,
      financialEmail: _clientEmail,
      extraEmails: _getExtraEmails,
      financialPhone: _phoneNumber.removeSpecialCharacters,
    );

    savePersonUseCase.execute(
        client: client,
        success: () => onTapBackButton?.call(isFormComplete: true),
        failure: (error) {
          onFailureSaveClient?.call(error.description);
          _changeLoadingStatus(false);
        });
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _validateCpf() {
    _errorText = !_cpf.isValidCpf ? l10n.registerPersonInvalidCpfInputError : null;
  }

  void _validateZipCode() {
    _errorText = _zipCode.isEmpty ? l10n.registerPersonZipCodeInputError : null;
  }

  void _validateAddress() {
    _errorText = _address.isEmpty ? l10n.registerPersonAddressInputError : null;
  }

  void _validateAddressNumber() {
    _errorText = _addressNumber.isEmpty ? l10n.registerPersonAddressNumberInputError : null;
  }

  void _validateClientName() {
    _errorText = _clientName.isEmpty ? l10n.registerPersonNameClientInputError : null;
  }

  void _validateClientEmail() {
    if (_clientEmail.isEmpty) {
      _errorText = l10n.registerPersonFillEmailClientInputError;
    } else if (!_clientEmail.isEmail) {
      _errorText = l10n.registerPersonTypeValidEmailInputError;
    } else {
      _errorText = null;
    }
  }

  void _validateSecondaryEmail() {
    final secondEmail = _clientSecondaryEmail;
    if (secondEmail == null) {
      _secondErrorText = null;
      return;
    }
    if (secondEmail.isEmpty) {
      _secondErrorText = l10n.registerCompanyFillEmailClientInputError;
    } else if (!secondEmail.isEmail) {
      _secondErrorText = l10n.registerCompanyTypeValidEmailInputError;
    } else {
      _secondErrorText = null;
    }
  }

  void _validateClientPhone() {
    final phoneNumber = _phoneNumber.removeSpecialCharacters;

    if (_phoneNumber.isEmpty) {
      _errorText = l10n.registerPersonFillClientPhoneInputError;
    } else if (!phoneNumber.isPhoneNumber) {
      _errorText = l10n.registerPersonTypeValidPhoneInputError;
    } else {
      _errorText = null;
    }
  }
}
