import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/page_view.dart';

import '../../shared/utils/cpf.dart';
import '../../support/extensions/string_validations.dart';
import 'register_person_view_controller.dart';
import 'use_cases/get_cep_use_case.dart';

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
  int _currentStep = 0;

  final GetCepUseCaseProtocol getCepUseCase;

  final PageController _pageController = PageController();

  RegisterPersonViewModel({required this.getCepUseCase});

  @override
  String? get errorTextField => _errorText;

  @override
  String? get address => _address;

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
        if (_errorText == null) {
          _currentStep++;
          _pageController.jumpToPage(_currentStep);
        }
        break;
      case 1:
        _validateCep();
        if (_errorText == null) {
          _getCep();
        }
        break;
      case 2:
        _validateAddress();
        if (_errorText == null) {
          _currentStep++;
          _pageController.jumpToPage(_currentStep);
        }

        break;
      case 3:
        _validateAddressNumber();
        if (_errorText == null) {
          _currentStep++;
          _pageController.jumpToPage(_currentStep);
        }

        break;
      case 4:
        _currentStep++;
        _pageController.jumpToPage(_currentStep);
        break;
      case 5:
        _validateClientName();
        if (_errorText == null) {
          _currentStep++;
          _pageController.jumpToPage(_currentStep);
        }
        break;
      case 6:
        _validateClientEmail();
        if (_errorText == null) {
          _currentStep++;
          _pageController.jumpToPage(_currentStep);
        }
        break;
      case 7:
        _validateClientphone();
        _validateClientphone();
        if (_errorText == null) {}
        break;
    }

    notifyListeners();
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
    _errorText = null;
    if (_currentStep == -1) {
      onTapBackButton?.call();
    }
    print(_currentStep);
    _currentStep--;
    _pageController.jumpToPage(_currentStep);
  }
}
