import 'package:flutter_gen/gen_l10n/localization.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../shared/models/empresa_model.dart';
import '../../../shared/models/myself_model.dart';
import '../../../shared/utils/validators.dart';
import '../../../support/utils/constants.dart';
import '../../menu/use_cases/stop_billing_use_case.dart';
import '../uses_cases/profile_save_phone_use_case.dart';
import '../uses_cases/profile_use_case.dart';
import 'profile_account_view_controller.dart';

class ProfileAccountViewModel extends ProfileAccountProtocol {
  //Properties private
  String _valueCRM = '';
  String? _errorTextCrm;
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
  String get crm => _account.crm ?? '';

  @override
  String get name => _account.name ?? '';

  @override
  String get email => _account.email ?? '';

  @override
  String get phone => _account.phone ?? '';

  @override
  String? get errorTextCrm => _errorTextCrm;

  @override
  String? get errorTextPhone => _errorTextPhone;

  @override
  String get enterpriseName {
    return _hasCompany ? _account.enterprises?.first.name ?? '' : '';
  }

  @override
  String get documentNumber {
    return _hasCompany ? _account.enterprises?.first.documentNumber ?? '' : '';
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

        _valueCRM = userData.crm ?? '';
        _valuePhone = userData.phone ?? '';

        notifyListeners();
        _setLoading(false);
      },
      failure: (error) {
        onFailureGetAccount?.call(error.description);
        _setLoading(false);
      },
    );
  }

  @override
  MaskTextInputFormatter get formatterPhone {
    return MaskTextInputFormatter(mask: Constants.phoneMask, filter: {'0': RegExp(Constants.regexPhoneNumber)});
  }

  @override
  void didTapEditProfile() {
    _isEditMode = !_isEditMode;
    notifyListeners();
  }

  @override
  void updateCRMNumber(String newValueCRM) {
    _valueCRM = newValueCRM;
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

  bool get isNotValidFields {
    _errorTextCrm = _validateCrm();
    _errorTextPhone = _validatePhone();
    notifyListeners();

    final validates = [_errorTextCrm ?? '', _errorTextPhone ?? ''];

    return validates.join().isNotEmpty;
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

  Empresa? get _company {
    if (_account.enterprises?.isNotEmpty ?? false) return _account.enterprises?.first;
  }

  void _saveDataUser() {
    _setLoading(true);
    profileUpdateDataUserUseCase.execute(
      crm: _valueCRM,
      phone: _valuePhone,
      success: () {
        onSuccessSaveUserData?.call();
        _setLoading(false);
      },
      failure: (error) {
        onFailureGetAccount?.call(error.description);
        _setLoading(false);
      },
    );
  }

  String? _validatePhone() {
    if (_valuePhone.isEmpty) return l10n.phoneInputError;
    if (!Validator.isPhoneNumber(_valuePhone)) return l10n.phoneInputErrorNotValid;
  }

  String? _validateCrm() {
    if (_valueCRM.isEmpty) return l10n.crmInputError;
    if (!Validator.isCRM(_valueCRM)) return l10n.crmInputErrorMessageNotValid;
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

  @override
  bool get hasNotCompany => _account.enterprises?.isEmpty ?? false;

  @override
  bool get isLoadingSwitch => _isLoadingSwitch;

  @override
  bool get switchValue => _switchValue;

  void _stopBilling() {
    stopBillingUseCase.execute(
      id: _account.enterprises?.first.id ?? '',
      failure: (error) {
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
}
