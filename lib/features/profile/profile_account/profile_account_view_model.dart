
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../localization/localization.dart';
import '../../../shared/models/empresa_model.dart';
import '../../../shared/models/myself_model.dart';
import '../../../support/enums/brazilian_states.dart';
import '../../../support/extensions/string_formatter.dart';
import '../../../support/extensions/string_validations.dart';
import '../../menu/use_cases/stop_billing_use_case.dart';
import '../uses_cases/profile_save_phone_use_case.dart';
import '../uses_cases/profile_use_case.dart';
import 'profile_account_view_controller.dart';

class ProfileAccountViewModel extends ProfileAccountProtocol {
  //Properties private
  String _crmNumber = '';
  String _crmState = 'UF';
  String? _errorTextCrmNumber;
  String? _errorTextCrmUf;
  String _valuePhone = '';
  String? _errorTextPhone;

  bool _switchValue = false;
  bool _isLoadingSwitch = false;
  bool _isLoading = false;
  bool _isEditMode = false;

  Myself _account = Myself();

  final Localization l10n;
  final ProfileUseCaseProtocol profileAccountUseCase;
  final StopBillingUseCaseProtocol stopBillingUseCase;
  final ProfileUpdateDataUserUseCaseProtocol profileUpdateDataUserUseCase;

  ProfileAccountViewModel({
    required this.l10n,
    required this.stopBillingUseCase,
    required this.profileAccountUseCase,
    required this.profileUpdateDataUserUseCase,
  });

  //Getters
  @override
  bool get isLoading => _isLoading;

  @override
  bool get isEditMode => _isEditMode;

  @override
  String get crmFormated => _account.crm ?? '';

  @override
  String get name => _account.name ?? '';

  @override
  String get email => _account.email ?? '';

  @override
  String get phone => _account.phone ?? '';

  @override
  String get errorTextCrmNumber => _errorTextCrmNumber ?? '';

  @override
  String get errorTextCrmUf => _errorTextCrmUf ?? '';

  @override
  String? get errorTextPhone => _errorTextPhone;

  @override
  bool get hasNotCompany => _account.enterprises?.isEmpty ?? false;

  @override
  bool get isLoadingSwitch => _isLoadingSwitch;

  @override
  bool get switchValue => _switchValue;

  @override
  String get enterpriseName {
    return _hasCompany ? _account.enterprises?.first.name ?? '' : '';
  }

  @override
  String get documentNumber {
    return _hasCompany ? _account.enterprises?.first.documentNumber?.formatAsCnpj() ?? '' : '';
  }

  @override
  String get crmNumber => _crmNumber;

  @override
  String get crmState {
    if (statesAcronym.contains(_crmState)) {
      return _crmState;
    }
    return BrazilianStates.federativeUnit.stateAcronym;
  }

  @override
  List<String> get statesAcronym => BrazilianStates.getStateAcronyms();

  Empresa? get _company {
    if (_account.enterprises?.isNotEmpty ?? false) return _account.enterprises?.first;
  }

  bool get isNotValidFields {
    _validateCrm();
    _validatePhone();
    notifyListeners();

    final validates = [_errorTextCrmNumber ?? '', _errorTextPhone ?? '', _errorTextCrmUf ?? ''];

    return validates.join().isNotEmpty;
  }

  bool get _hasCompany => _account.enterprises?.isNotEmpty ?? false;

  //Public Methods
  @override
  void getAccount() {
    _setLoading(true);
    profileAccountUseCase.execute(
      success: (userData) {
        _account = userData;
        _switchValue = _company?.isProducing ?? true;
        _valuePhone = userData.phone ?? '';

        _splitCrm(userData.crm);

        notifyListeners();
        _setLoading(false);
      },
      failure: (error) async {
         await Sentry.captureMessage('Erro ao buscar dados do usuário: ${error.description}');
        onFailureGetAccount?.call(error.description);
        _setLoading(false);
      },
    );
  }

  @override
  void didTapSwitchEditMode() {
    _isEditMode = !_isEditMode;
    notifyListeners();
  }

  @override
  void updateCrmNumber(String newCrmNumber) {
    _crmNumber = newCrmNumber;
  }

  @override
  void updateCrmState(String? newCrmState) {
    _crmState = newCrmState ?? '';
  }

  @override
  void updatePhoneNumber(String newValuePhone) {
    _valuePhone = newValuePhone;
  }

  @override
  Future<bool> didTapNavigatePrevious() {
    if (_isEditMode) {
      onNavigateBack?.call();
      Future.value(false);
    }
    return Future.value(true);
  }

  @override
  void updateAllData() {
    if (isNotValidFields) return;

    _saveDataUser();
    _isEditMode = false;
    notifyListeners();
  }

  //Private Methods
  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  String _crmData() {
    if (_crmNumber.isNotEmpty && _crmState != 'UF') {
      return '$_crmNumber/$_crmState';
    }
    return '';
  }

  void _saveDataUser() {
    _setLoading(true);
    profileUpdateDataUserUseCase.execute(
      crm: _crmData(),
      phone: _valuePhone,
      success: () {
        onSuccessSaveUserData?.call();
        _setLoading(false);
      },
      failure: (error) async {
         await Sentry.captureMessage('Erro ao salvar dados do usuário: ${error.description}');
        onFailureGetAccount?.call(error.description);
        _setLoading(false);
      },
    );
  }

  void _validatePhone() {
    if (_valuePhone.isEmpty) {
      _errorTextPhone = l10n.phoneInputError;
    } else if (!_valuePhone.removeSpecialCharacters.isPhoneNumber) {
      _errorTextPhone = l10n.phoneInputErrorNotValid;
    } else {
      _errorTextPhone = null;
    }
  }

  void _validateCrm() {
    if (_crmNumber.isNotEmpty && _crmNumber.length < 4 || _crmNumber.length > 6) {
      _errorTextCrmNumber = l10n.myAccountCrmNumberInputError;
    } else if (_crmState != 'UF' && _crmNumber.isEmpty) {
      _errorTextCrmNumber = l10n.myAccountCrmNumberVoidInputError;
    } else if (_crmState == 'UF' && _crmNumber.isNotEmpty) {
      _errorTextCrmUf = l10n.myAccountCrmUfInputError;
    } else {
      _errorTextCrmNumber = null;
      _errorTextCrmUf = null;
    }
  }

  @override
  void didTapMoreInformations() {
    onTapMoreInformations?.call();
  }

  @override
  void didTapSwitch(bool? state) {
    _isLoadingSwitch = true;
    notifyListeners();
    _stopBilling();
  }

  void _stopBilling() {
    stopBillingUseCase.execute(
      id: _account.enterprises?.first.id ?? '',
      failure: (error)async {
         await Sentry.captureMessage('Erro ao parar faturamento: ${error.description}');
        _isLoadingSwitch = false;
        onFailureStopBilling?.call(error.description);
        notifyListeners();
      },
      success: () {
        _isLoadingSwitch = false;
        _switchValue = !_switchValue;
        onSucessStopBilling?.call();
        notifyListeners();
      },
    );
  }

  void _splitCrm(String? crm) {
    final hasNotCrm = crm?.isNotEmpty ?? false;
    if (hasNotCrm) {
      _crmNumber = crm?.split('/').first ?? '';
      _crmState = crm?.split('/').elementAt(1) ?? '';
    }
  }
}
