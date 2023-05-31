import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../support/extensions/string_validations.dart';
import 'register_company_view_controller.dart';
import 'use_cases/get_company_use_case.dart';

class RegisterCompanyViewModel extends RegisterCompanyProtocol {
  String _cnpj = '';
  String _address = '';
  String _addressNumber = '';
  String _addressComplement = '';
  String _financialContact = '';
  String _financialEmail = '';
  String _financialPhone = '';
  String? _errorText;

  bool _isFinalStep = false;
  bool? _isLoading;
  int _currentStep = 0;

  final int _totalSteps = 8;

  final Localization l10n;
  final PageController pageControllerPageView;

  final GetCompanyDataUseCaseProtocol getCompanyDataUseCase;

  RegisterCompanyViewModel({
    required this.l10n,
    required this.pageControllerPageView,
    required this.getCompanyDataUseCase,
  });

  @override
  String? get errorTextField => _errorText;

  @override
  double get progress => (_currentStep + 1) / _totalSteps;

  @override
  String? get cnpj => _cnpj;

  @override
  String? get address => _address;

  @override
  String? get addressNumber => _addressNumber;

  @override
  String? get addressComplement => _addressComplement;

  @override
  String? get financialContact => _financialContact;

  @override
  String? get financialEmail => _financialEmail;

  @override
  bool get isFinalStep => _isFinalStep;

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  PageController get pageController => pageControllerPageView;

  @override
  void updateCnpj(String cnpj) {
    _cnpj = cnpj;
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
  void updateFinancialPhone(String financialPhone) {
    _financialPhone = financialPhone;
  }

  //  if (_errorText == null) {
  //   _getCnpj();
  // }

  @override
  void didTapNextQuestion() {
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
  Future<bool> didTapCloseForm() {
    onCloseForm?.call();
    return Future.value(false);
  }

  @override
  void didTapSubmitForm() {}

  void _nextStep({bool? isFinalStep}) {
    if (_errorText != null) return;
    _currentStep++;
    pageControllerPageView.jumpToPage(_currentStep);
    _isFinalStep = isFinalStep ?? false;
  }

  void _getCompanyData() {
    _changeLoadingStatus(true);
    getCompanyDataUseCase.execute(
        companyNumber: _cnpj.removeSpecialCharacters,
        success: (companyData) {
          _address = '${companyData.street}';
        },
        failure: (error) {
          _changeLoadingStatus(false);
          _nextStep();
        });
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _validateCnpj() {
    _errorText = !_cnpj.isValidCnpj ? 'Informe um CNPJ válido' : null;
  }

  void _validateAddress() {
    _errorText = _address.isEmpty ? 'Informe um endereço' : null;
  }

  void _validateAddressNumber() {
    _errorText = _addressNumber.isEmpty ? 'Informe o número do endereço' : null;
  }

  void _validateFinancialContact() {
    _errorText = _financialContact.isEmpty ? 'Informe o nome de um contato financeiro' : null;
  }

  void _validateFinancialEmail() {
    if (_financialEmail.isEmpty) {
      _errorText = 'Digite um email';
    } else if (!_financialEmail.isEmail) {
      _errorText = 'Digite um email válido';
    } else {
      _errorText = null;
    }
  }

  void _validateFinancialPhone() {
    final financialPhone = _financialPhone.removeSpecialCharacters;

    if (_financialPhone.isEmpty) {
      _errorText = 'Preencha o número de telefone';
    } else if (!financialPhone.isPhoneNumber) {
      _errorText = l10n.registerPersonTypeValidPhoneInputError;
    } else {
      _errorText = null;
    }
  }
}
