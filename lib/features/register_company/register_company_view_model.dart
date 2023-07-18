import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/extensions/string_formatter.dart';
import '../../models/client.dart';
import '../../models/company_data.dart';
import '../../support/extensions/string_validations.dart';
import 'register_company_view_controller.dart';
import 'use_cases/get_company_use_case.dart';
import 'use_cases/save_company_use_case.dart';

class RegisterCompanyViewModel extends RegisterCompanyProtocol {
  String _cnpjNumber = '';
  final String _companyType = 'JURIDICA';
  String _address = '';
  String _fullAddress = '';
  String _addressNumber = '';
  String _addressComplement = '';
  String _financialContact = '';
  String _financialEmail = '';
  String _financialPhone = '';
  String? _errorText;
  String? _secondErrorText;
  String? _secondaryEmail;

  bool _isFinalStep = false;
  bool _isLoading = false;
  bool _hasCompanyData = false;
  bool _hasSecondaryEmail = false;

  int _currentStep = 0;
  final int _totalSteps = 8;

  CompanyData? companyData;

  final Localization l10n;
  final SaveCompanyUseCase saveCompanyUseCase;

  final GetCompanyDataUseCaseProtocol getCompanyDataUseCase;

  RegisterCompanyViewModel({
    required this.l10n,
    required this.saveCompanyUseCase,
    required this.pageController,
    required this.getCompanyDataUseCase,
    this.companyData,
  });

  @override
  final PageController pageController;

  @override
  bool get hasSecondaryEmail => _hasSecondaryEmail;

  @override
  String? get activityDescription => companyData?.activity?.description;

  @override
  String? get errorTextField => _errorText;

  @override
  String? get secondTextFieldError => _secondErrorText;

  @override
  double get progress => (_currentStep + 1) / _totalSteps;

  @override
  String? get situation => companyData?.situation ?? '';

  @override
  String get companyName => companyData?.name ?? '';

  @override
  String? get comercialName => companyData?.comercialName == '' ? companyData?.name : companyData?.comercialName;

  @override
  String get cnpjNumber => _cnpjNumber;

  @override
  String get continueOrFinalizeForm =>
      _isFinalStep ? l10n.registerPersonFinalizeInputTitle : l10n.registerPersonContinueInputTitle;

  @override
  String get address {
    _address = companyData?.street ?? _address;
    return _address;
  }

  @override
  String get fullAddress {
    if (_hasCompanyData) {
      final zipCodeFormated = companyData?.zipCode.formatAsCep();
      return '${companyData?.street},N°. ${companyData?.number}, ${companyData?.neighbourhood}, ${companyData?.city}/${companyData?.uf}, CEP: $zipCodeFormated';
    } else {
      return _fullAddress;
    }
  }

  @override
  String get addressNumber {
    _addressNumber = companyData?.number ?? _addressNumber;
    return _addressNumber;
  }

  @override
  String? get addressComplement => _addressComplement;

  @override
  String get financialContact => _financialContact;

  @override
  String get financialEmail => _financialEmail;

  @override
  String? get secondaryEmail => _secondaryEmail;

  @override
  bool get isLoading => _isLoading;

  @override
  void updateCnpj(String cnpjNumber) {
    _cnpjNumber = cnpjNumber;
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
  void updateFinancialContact(String financialContact) {
    _financialContact = financialContact;
  }

  @override
  void updateFinancialEmail(String financialEmail) {
    _financialEmail = financialEmail;
  }

  @override
  void updateSecondaryEmail(String email) {
    _secondaryEmail = email;
  }

  @override
  void updateFinancialPhone(String financialPhone) {
    _financialPhone = financialPhone;
  }

  @override
  void didTapNextQuestion() {
    if (_isFinalStep) {
      _validateFinancialPhone();
      if (_errorText == null) {
        _saveCompany();
      }
      notifyListeners();
    } else {
      switch (_currentStep) {
        case 0:
          _validateCnpj();
          if (_errorText == null) {
            _getCompanyData();
          }
          break;
        case 1:
          _nextStep();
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
          _validateFinancialContact();
          _nextStep();
          break;
        case 6:
          _validateFinancialEmail();
          _validateSecondaryEmail();
          _nextStep(isFinalStep: true);
          break;
      }

      notifyListeners();
    }
  }

  @override
  void didTapPreviousQuestion() {
    if (_currentStep <= 0 || _hasCompanyData && _currentStep == 1) {
      return onCloseForm?.call();
    }
    _currentStep--;
    _errorText = null;
    _isFinalStep = false;
    pageController.jumpToPage(_currentStep);

    notifyListeners();
  }

  @override
  Future<bool> didTapCloseForm() {
    onCloseForm?.call();
    return Future.value(false);
  }

  @override
  void loadContent() {
    if (companyData != null) {
      _hasCompanyData = true;
      _currentStep = 1;
    }
  }

  @override
  void toggleSecondaryEmail(bool isEnabled) {
    _hasSecondaryEmail = isEnabled;
    if (isEnabled) {
      _secondaryEmail = '';
    } else {
      _secondaryEmail = null;
    }
    notifyListeners();
  }

  void _nextStep({bool? isFinalStep}) {
    if (_errorText != null || _secondErrorText != null) return;
    _currentStep++;
    pageController.jumpToPage(_currentStep);
    _isFinalStep = isFinalStep ?? false;
  }

  void _getCompanyData() {
    _changeLoadingStatus(true);
    getCompanyDataUseCase.execute(
        companyNumberCnpj: _cnpjNumber.removeSpecialCharacters,
        success: (companyData) {
          this.companyData = companyData;
          final zipCodeFormated = companyData.zipCode.formatAsCep();
          _address = companyData.street;
          _addressNumber = companyData.number;
          _fullAddress =
              '${companyData.street}, N°. ${companyData.number}, ${companyData.neighbourhood}, ${companyData.city}/${companyData.uf}, CEP: $zipCodeFormated';

          _changeLoadingStatus(false);
          _nextStep();
        },
        failure: (error) {
          _changeLoadingStatus(false);
          _nextStep();
        });
  }

  void _saveCompany() {
    _changeLoadingStatus(true);
    final client = Client(
      situation: situation,
      personKind: _companyType,
      name: companyName,
      commercialName: comercialName,
      zipCode: companyData?.zipCode.removeSpecialCharacters ?? '',
      documentNumber: companyData?.cnpj.removeSpecialCharacters ?? '',
      street: _address,
      number: _addressNumber,
      complement: _addressComplement,
      financialEmail: _financialEmail,
      extraEmails: _getExtraEmails,
      financialPhone: _financialPhone.removeSpecialCharacters,
      financialName: _financialContact,
      uf: companyData?.uf,
      neighborhood: companyData?.neighbourhood,
      city: companyData?.city,
      stateRegistration: companyData?.stateRegistration,
      municipalRegistration: companyData?.municipalRegistration,
      municipalIbgeCode: companyData?.municipalIbgeCode,
    );

    saveCompanyUseCase.execute(
        client: client,
        success: onFinishForm,
        failure: (error) {
          onFailureSaveClient?.call(error.description);
          _changeLoadingStatus(false);
        });
  }

  List<String> get _getExtraEmails {
    final email = _secondaryEmail;
    if (email == null) return [];

    return [email];
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _validateCnpj() {
    _errorText = !_cnpjNumber.isValidCnpj ? l10n.registerCompanyInvalidCnpjInputError : null;
  }

  void _validateAddress() {
    _errorText = _address.isEmpty ? l10n.registerCompanyAddressInputError : null;
  }

  void _validateAddressNumber() {
    _errorText = _addressNumber.isEmpty ? l10n.registerCompanyAddressNumberInputError : null;
  }

  void _validateFinancialContact() {
    _errorText = _financialContact.isEmpty ? l10n.registerCompanyFinancialContactInputError : null;
  }

  void _validateFinancialEmail() {
    if (_financialEmail.isEmpty) {
      _errorText = l10n.registerCompanyFillEmailClientInputError;
    } else if (!_financialEmail.isEmail) {
      _errorText = l10n.registerCompanyTypeValidEmailInputError;
    } else {
      _errorText = null;
    }
  }

  void _validateSecondaryEmail() {
    final secondEmail = _secondaryEmail;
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

  void _validateFinancialPhone() {
    final financialPhone = _financialPhone.removeSpecialCharacters;

    if (_financialPhone.isEmpty) {
      _errorText = l10n.registerCompanyFillClientPhoneInputError;
    } else if (!financialPhone.isPhoneNumber) {
      _errorText = l10n.registerPersonTypeValidPhoneInputError;
    } else {
      _errorText = null;
    }
  }
}
