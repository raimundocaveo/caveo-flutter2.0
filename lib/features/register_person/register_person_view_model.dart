import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../models/client.dart';
import '../../models/zip_code.dart';
import '../../support/extensions/string_validations.dart';
import 'address_form/address_form_view.dart';
import 'address_form/address_form_view_model.dart';
import 'register_person_view_controller.dart';
import 'use_cases/get_zip_code_use_case.dart';
import 'use_cases/save_person_use_case.dart';

class RegisterPersonViewModel extends RegisterPersonProtocol implements AddressFormViewModelDelegate {
  final String _physicalPerson = 'FISICA';
  String _cpf = '';
  String _zipCode = '';
  String _city = '';
  String _uf = '';
  String _neighborhood = '';
  String _street = '';

  String? _cityErrorText;
  String? _streetErrorText;
  String? _stateErrorText;
  String? _neighborhoodErrorText;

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

  ZipCode? _addressConsult;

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
        if (_isValidAddress) {
          _nextStep();
        }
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
        _errorText = validateEmail(email: _clientEmail);
        _secondErrorText = validateEmail(email: _clientSecondaryEmail, optional: true);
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
        _uf = zipCode.uf;
        _addressConsult = zipCode;
        _city = zipCode.localName;
        _street = zipCode.streetName;
        _neighborhood = zipCode.neighborhood;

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
      street: _street,
      uf: _uf,
      city: _city,
      neighborhood: _neighborhood,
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
      },
    );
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

  bool get _isValidAddress {
    _cityErrorText = _city.isEmpty ? l10n.invoiceAddressInformCityInputError : null;
    _streetErrorText = _street.isEmpty ? l10n.invoiceAddressInformPlaceInputError : null;
    _stateErrorText = _uf.isEmpty || _uf == 'UF' ? l10n.invoiceAddressInformStateInputError : null;
    _neighborhoodErrorText = _neighborhood.isEmpty ? l10n.invoiceAddressInformNeighborhoodInputError : null;

    notifyListeners();

    final errorTexts = [
      _cityErrorText ?? '',
      _stateErrorText ?? '',
      _streetErrorText ?? '',
      _neighborhoodErrorText ?? '',
    ].join();

    return errorTexts.isEmpty;
  }

  void _validateAddressNumber() {
    _errorText = _addressNumber.isEmpty ? l10n.registerPersonAddressNumberInputError : null;
  }

  void _validateClientName() {
    _errorText = _clientName.isEmpty ? l10n.registerPersonNameClientInputError : null;
  }

  String? validateEmail({required String? email, bool? optional}) {
    if (email == null) {
      if (optional == true) return null;
      return l10n.registerCompanyFillEmailClientInputError;
    }

    if (email.isEmpty) return l10n.registerCompanyFillEmailClientInputError;
    if (!email.isEmail) return l10n.registerCompanyTypeValidEmailInputError;
    return null;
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

  @override
  AddressFormViewModelProtocol get addressFormViewModel {
    return AddressFormViewModel(
      delegate: this,
      zipCode: _addressConsult,
      cityErrorText: _cityErrorText,
      stateErrorText: _stateErrorText,
      streetErrorText: _streetErrorText,
      neighborhoodErrorText: _neighborhoodErrorText,
    );
  }

  @override
  void updateCity(String? city) {
    _city = city ?? '';
  }

  @override
  void updateNeighborhood(String? neighborhood) {
    _neighborhood = neighborhood ?? '';
  }

  @override
  void updateState(String? state) {
    _uf = state ?? '';
  }

  @override
  void updateStreet(String? street) {
    _street = street ?? '';
  }
}
