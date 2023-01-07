import 'package:flutter_gen/gen_l10n/localization.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../shared/models/myself_model.dart';
import '../../../shared/utils/validators.dart';
import '../../../support/utils/constants.dart';
import '../uses_cases/profile_save_crm_use_case.dart';
import '../uses_cases/profile_save_phone_use_case.dart';
import '../uses_cases/profile_use_case.dart';
import 'profile_account_view_controller.dart';

class ProfileAccountViewModel extends ProfileAccountProtocol {
  //Properties private
  String? _errorTextCrm;
  String _valueCRM = '';
  bool _isLoading = false;
  String? _errorTextPhone;
  String _valuePhone = '';
  Myself _account = Myself();
  bool _isVisibleCRM = false;
  bool _isVisiblePhone = false;
  bool _isPreviousCrm = false;
  bool _isPreviousPhone = false;

  final Localization l10n;
  final ProfileUseCaseProtocol profileAccountUseCase;
  final ProfileSaveInfoPhoneUseCaseProtocol profileSavePhone;
  final ProfileSaveInfoCrmUseCaseProtocol profileSaveInfoCrmUseCase;

  ProfileAccountViewModel({
    required this.l10n,
    required this.profileSavePhone,
    required this.profileAccountUseCase,
    required this.profileSaveInfoCrmUseCase,
  });

  //Getters
  @override
  bool get isLoading => _isLoading;

  @override
  String get valueCRM => _valueCRM;

  @override
  bool get isVisibleCRM => _isVisibleCRM;

  @override
  String get crm => _account.crm ?? '';

  @override
  String get name => _account.name ?? '';

  @override
  String get email => _account.email ?? '';

  @override
  String get phone => _account.phone ?? '';

  @override
  String get valuePhone => _valuePhone;

  @override
  bool get isVisiblePhone => _isVisiblePhone;

  @override
  String? get errorTextCrm => _errorTextCrm;

  @override
  String? get errorTextPhone => _errorTextPhone;

  @override
  String get enterpriseName => _account.enterprises?.first.name ?? '';

  @override
  String get documentNumber => _account.enterprises?.first.documentNumber ?? '';

  //Public Methods
  @override
  void getAccount() {
    _setLoading(true);
    profileAccountUseCase.execute(
      success: (userData) {
        _account = userData;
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
  void onTapEditCRM() {
    _setPreviousCrm(_isPreviousCrm);
    _setVisibleCRM(_isVisibleCRM);
  }

  @override
  void onTapEditPhone() {
    _setPreviousPhone(!_isPreviousPhone);
    _setVisiblePhone(_isVisiblePhone);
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
    if (_isPreviousCrm || _isPreviousPhone) {
      onNavigateBack?.call();
      Future.value(false);
    }
    return Future.value(true);
  }

  @override
  void cleanFields() {
    _valueCRM = '';
    _valuePhone = '';
    _errorTextCrm = null;
    _errorTextPhone = null;
    notifyListeners();
  }

  //Private Methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setVisibleCRM(bool visible) {
    _isVisibleCRM = !visible;
    notifyListeners();
  }

  void _setVisiblePhone(bool visible) {
    _isVisiblePhone = !visible;
    notifyListeners();
  }

  @override
  void updateAllData() {
    if (_valueCRM.isEmpty && _isVisibleCRM) {
      _errorTextCrm = 'Campo de crm vazio';
      notifyListeners();
    }

    if (_valuePhone.isEmpty && _isVisiblePhone) {
      _errorTextPhone = 'Campo de telefone vazio';
      notifyListeners();
    }
    if (_valueCRM.isNotEmpty && _valueCRM.length == 8) {
      _saveInfoCrm();
      _valueCRM = '';
      _isVisibleCRM = false;
      _errorTextCrm = null;
    }
    final isPhone = Validator.isPhoneNumber(_valuePhone);
    if (_valuePhone.isNotEmpty && isPhone) {
      _saveInfoPhone();
      _valuePhone = '';
      _isVisiblePhone = false;
      _errorTextPhone = null;
    }

    if (!Validator.isPhoneNumber(_valuePhone) && _isVisiblePhone) {
      _errorTextPhone = l10n.phoneInputErrorMessage;
      notifyListeners();
    }

    if (_valueCRM.length < 8 && _isVisibleCRM) {
      _errorTextCrm = 'Insira um crm válido';
      notifyListeners();
    }
  }

  void _saveInfoCrm() {
    _setLoading(true);
    profileSaveInfoCrmUseCase.execute(
      crm: _valueCRM,
      success: () {
        _setLoading(false);

        onSuccessSaveUserData?.call();
      },
      failure: (error) {
        onFailureGetAccount?.call(error.description);
      },
    );
  }

  void _saveInfoPhone() {
    _setLoading(true);
    profileSavePhone.execute(
      phone: _valuePhone,
      success: () {
        _setLoading(false);

        onSuccessSaveUserData?.call();
      },
      failure: (error) {
        onFailureGetAccount?.call(error.description);
      },
    );
  }

  void _setPreviousCrm(bool value) {
    _isPreviousCrm = value;
    notifyListeners();
  }

  void _setPreviousPhone(bool value) {
    _isPreviousPhone = value;
    notifyListeners();
  }
}
