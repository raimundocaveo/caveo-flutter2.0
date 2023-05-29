import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/page_view.dart';

import '../../models/client.dart';
import '../../support/extensions/string_validations.dart';
import '../../support/utils/localize.dart';
import 'register_person_view_controller.dart';
import 'use_cases/get_cep_use_case.dart';
import 'use_cases/save_person_use_case.dart';

class RegisterPersonViewModel extends RegisterPersonProtocol {
  final String _typePerson = 'FISICA';
  String _cpf = '';
  String _cep = '';
  String _address = '';
  String _addressNumber = '';
  String _addressComplement = '';
  String _clientName = '';
  String _clientEmail = '';
  String _phoneNumber = '';
  String? _errorText;
  bool _isFinalStep = false;
  bool? _isLoading;
  int _currentStep = 0;

  final int _totalSteps = 8;

  final l10n = Localize.instance.l10n;

  final GetCepUseCaseProtocol getCepUseCase;
  final SavePersonUseCaseProtocol savePersonUseCase;
  final PageController pageControllerPageView;

  RegisterPersonViewModel({
    required this.getCepUseCase,
    required this.savePersonUseCase,
    required this.pageControllerPageView,
  });

  @override
  String? get errorTextField => _errorText;

  @override
  String? get cpf => _cpf;

  @override
  int get currentStep => _currentStep;

  @override
  int get totalSteps => _totalSteps;

  @override
  String? get cep => _cep;

  @override
  String? get address => _address;

  @override
  String? get clientName => _clientName;

  @override
  String? get clientEmail => _clientEmail;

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
  void updateCep(String cep) {
    _cep = cep;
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
  void updatePhoneNumber(String phoneNumber) {
    _phoneNumber = phoneNumber;
  }

  @override
  void didTapNextQuestion() {
    switch (_currentStep) {
      case 0:
        _validateCpf();
        _nextStep(isFinalStep: false);
        break;
      case 1:
        _validateCep();
        if (_errorText == null) {
          _getCep();
          _isFinalStep = false;
        }
        break;
      case 2:
        _validateAddress();
        _nextStep(isFinalStep: false);
        break;
      case 3:
        _validateAddressNumber();
        _nextStep(isFinalStep: false);

        break;
      case 4:
        _nextStep(isFinalStep: false);

        break;
      case 5:
        _validateClientName();
        _nextStep(isFinalStep: false);
        break;
      case 6:
        _validateClientEmail();
        _nextStep(isFinalStep: true);
        break;
      default:
        pageControllerPageView.jumpToPage(0);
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
    _validateClientphone();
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

  void _nextStep({required bool isFinalStep}) {
    if (_errorText == null) {
      _currentStep++;
      pageControllerPageView.jumpToPage(_currentStep);
      _isFinalStep = isFinalStep;
    }
  }

  void _getCep() {
    _changeLoadingStatus(true);
    getCepUseCase.execute(
      cep: _cep,
      success: (cep) {
        _address = '${cep.descricao} ${cep.bairro}';
        _currentStep++;
        pageControllerPageView.jumpToPage(_currentStep);
        _changeLoadingStatus(false);
      },
      failure: (error) {
        _currentStep++;
        _changeLoadingStatus(false);
        pageControllerPageView.jumpToPage(_currentStep);
      },
    );
  }

  void _savePerson() {
    _changeLoadingStatus(true);
    final client = Client(
      personKind: _typePerson,
      name: _clientName,
      documentNumber: _cpf.removeSpecialCharacters,
      cep: _cep.removeSpecialCharacters,
      street: _address,
      number: _addressNumber,
      complement: _addressComplement,
      financialEmail: _clientEmail,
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

  void _validateCpf() => _errorText = _getErrorCpfText();

  void _validateCep() => _errorText = _getErrorCepText();

  void _validateAddress() => _errorText = _getErrorAddress();

  void _validateAddressNumber() => _errorText = _getErrorAddressNumber();

  void _validateClientName() => _errorText = _getErrorClientName();

  void _validateClientEmail() => _errorText = _getErrorClientEmail();

  void _validateClientphone() => _errorText = _getErrorClientphone();

  String? _getErrorCpfText() => !_cpf.isValidCpf ? l10n.registerPersonInvalidCpfInputError : null;

  String? _getErrorCepText() => _cep.isEmpty ? l10n.registerPersonCepInputError : null;

  String? _getErrorAddress() => _address.isEmpty ? l10n.registerPersonAddressInputError : null;

  String? _getErrorAddressNumber() => _addressNumber.isEmpty ? l10n.registerPersonAddressNumberInputError : null;

  String? _getErrorClientName() => _clientName.isEmpty ? l10n.registerPersonNameClientInputError : null;

  String? _getErrorClientEmail() {
    if (_clientEmail.isEmpty) return l10n.registerPersonFillEmailClientInputError;

    if (!_clientEmail.isEmail) return l10n.registerPersonTypeValidEmailInputError;
  }

  String? _getErrorClientphone() {
    final phoneNumber = _phoneNumber.removeSpecialCharacters;
    if (_phoneNumber.isEmpty) return l10n.registerPersonFillClientPhoneInputError;

    if (!phoneNumber.isPhoneNumber) return l10n.registerPersonTypeValidphoneInputError;
  }
}
