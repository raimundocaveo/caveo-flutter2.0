import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/page_view.dart';

import '../../models/client.dart';
import '../../shared/utils/cpf.dart';
import '../../support/extensions/string_validations.dart';
import 'register_person_view_controller.dart';
import 'use_cases/get_cep_use_case.dart';
import 'use_cases/save_person_use_case.dart';

class RegisterPersonViewModel extends RegisterPersonProtocol {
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
  int _currentStep = 0;

  final GetCepUseCaseProtocol getCepUseCase;
  final SavePersonUseCaseProtocol savePersonUseCase;

  final PageController _pageController = PageController();

  RegisterPersonViewModel({required this.getCepUseCase, required this.savePersonUseCase});

  @override
  String? get errorTextField => _errorText;

  @override
  String? get address => _address;

  @override
  bool get isFinalStep => _isFinalStep;

  @override
  PageController get pageController => _pageController;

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
  void updateAddressComplement(String addressComplement) {
    _addressComplement = addressComplement;
  }

  @override
  void updateAddressNumber(String addressNumber) {
    _addressNumber = addressNumber;
  }

  @override
  void updateClientEmail(String clientEmail) {
    _clientEmail = clientEmail;
  }

  @override
  void updateClientName(String clientName) {
    _clientName = clientName;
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
        _pageController.jumpToPage(0);
    }

    notifyListeners();
  }

  void _nextStep({required bool isFinalStep}) {
    if (_errorText == null) {
      _currentStep++;
      _pageController.jumpToPage(_currentStep);
      _isFinalStep = isFinalStep;
    }
  }

  void _savePerson() {
    final client = Client(
        name: _clientName,
        documentNumber: _cpf,
        cep: _cep,
        street: _address,
        number: _addressNumber,
        complement: _addressComplement,
        financialEmail: _clientEmail,
        financialPhone: _phoneNumber,
        personKind: 'FISICA');
    savePersonUseCase.execute(client: client);
  }

  void _getCep() {
    getCepUseCase.execute(
      cep: _cep,
      success: (cep) {
        _address = '${cep.descricao} ${cep.bairro}';
        _currentStep++;
        _pageController.jumpToPage(_currentStep);

        notifyListeners();
      },
      failure: (error) {
        _currentStep++;
        _pageController.jumpToPage(_currentStep);
      },
    );
  }

  void _validateCpf() => _errorText = _getErrorCpfText();

  void _validateCep() => _errorText = _getErrorCepText();

  void _validateAddress() => _errorText = _getErrorAddress();

  void _validateAddressNumber() => _errorText = _getErrorAddressNumber();

  void _validateClientName() => _errorText = _getErrorClientName();

  void _validateClientEmail() => _errorText = _getErrorClientEmail();

  void _validateClientphone() => _errorText = _getErrorClientphone();

  String? _getErrorCpfText() => !CPF.isValid(_cpf) ? 'CPF inválido' : null;

  String? _getErrorCepText() => _cep.isEmpty ? 'Informe um CEP' : null;

  String? _getErrorAddress() => _address.isEmpty ? 'Preencha o campo endereço' : null;

  String? _getErrorAddressNumber() => _addressNumber.isEmpty ? 'Preencha o número do endereço' : null;

  String? _getErrorClientName() => _clientName.isEmpty ? 'Preencha o nome do cliente' : null;

  String? _getErrorClientEmail() {
    if (_clientEmail.isEmpty) return 'Preencha o email do cliente';

    if (!_clientEmail.isEmail) return 'Digite um email válido';
  }

  String? _getErrorClientphone() {
    if (_phoneNumber.isEmpty) return 'Preencha o telefone do cliente';

    if (!_phoneNumber.isPhoneNumber) return 'Digite um telefone válido';
  }

  @override
  void didTapPreviousQuestion() {
    if (_currentStep < 0) {
      onTapBackButton?.call();
    }
    _errorText = null;
    _currentStep--;
    _pageController.jumpToPage(_currentStep);
    notifyListeners();
    print(_currentStep);
  }

  @override
  void didTapSubmitForm() {
    _validateClientphone();
    if (_errorText == null) {
      _savePerson();
    }
    notifyListeners();
    print('finalizei o cadastro');
  }
}
