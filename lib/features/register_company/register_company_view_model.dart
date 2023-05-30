import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import 'register_company_view_controller.dart';

class RegisterCompanyViewModel extends RegisterCompanyProtocol {
  final String _cnpj = '';
  final String _address = '';
  final String _addressNumber = '';
  final String _addressComplement = '';
  final String _financialContact = '';
  final String _financialEmail = '';
  String financialPhone = '';
  String? _errorText;
  final bool _isFinalStep = false;
  bool? _isLoading;
  final int _currentStep = 0;

  final int _totalSteps = 8;

  final Localization l10n;
  final PageController pageControllerPageView;

  RegisterCompanyViewModel({
    required this.l10n,
    required this.pageControllerPageView,
  });

  @override
  String? get errorTextField => _errorText;

  @override
  String? get address => _address;

  @override
  String? get addressComplement => _addressComplement;

  @override
  String? get addressNumber => _addressNumber;

  @override
  String? get cnpj => _cnpj;

  @override
  String? get financialContact => _financialContact;

  @override
  String? get financialEmail => _financialEmail;

  @override
  int get currentStep => _currentStep;

  @override
  bool get isFinalStep => _isFinalStep;

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  PageController get pageController => pageControllerPageView;

  @override
  int get totalSteps => _totalSteps;

  @override
  Future<bool> didTapCloseForm() {
    onCloseForm?.call();
    return Future.value(false);
  }

  @override
  void didTapNextQuestion() {}

  @override
  void didTapPreviousQuestion() {}

  @override
  void didTapSubmitForm() {}

  @override
  void updateAddress(String address) {}

  @override
  void updateAddressComplement(String addressComplement) {}

  @override
  void updateAddressNumber(String addressNumber) {}

  @override
  void updateCnpj(String cnpj) {}

  @override
  void updateFinancialContact(String financialContact) {}

  @override
  void updateFinancialEmail(String financialEmail) {}

  @override
  void updateFinancialPhone(String financialPhone) {}
}
