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
  String _valueCRM = '';
  String? _errorTextCrm;
  String _valuePhone = '';
  bool _isLoading = false;
  String? _errorTextPhone;
  Myself _account = Myself();
  bool _isVisibleCRM = false;
  bool _isPreviousCrm = false;
  bool _isVisiblePhone = false;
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
  void didTapEditCRM() {
    _isPreviousCrm = !_isPreviousCrm;
    _isVisibleCRM = !_isVisibleCRM;
    notifyListeners();
  }

  @override
  void didTapEditPhone() {
    _isPreviousPhone = !_isPreviousPhone;
    _isVisiblePhone = !_isVisiblePhone;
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
    if (_isPreviousCrm || _isPreviousPhone) {
      onNavigateBack?.call();
      Future.value(false);
    }
    return Future.value(true);
  }

  @override
  void updateAllData() {
    _errorTextCrm = _validateCrm();
    _errorTextPhone = _validatePhone();
    notifyListeners();

    if (_valueCRM.length == 8) {
      _saveInfoCrm();
      _isVisibleCRM = false;
      _isPreviousCrm = false;
      notifyListeners();
    }

    if (Validator.isPhoneNumber(_valuePhone)) {
      _saveInfoPhone();
      _isVisiblePhone = false;
      _isPreviousPhone = false;
      notifyListeners();
    }
  }

  //Private Methods
  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _saveInfoCrm() {
    _setLoading(true);
    profileSaveInfoCrmUseCase.execute(
      crm: _valueCRM,
      success: () {
        _setLoading(false);

        if (_valueCRM.isNotEmpty && _valuePhone.isNotEmpty) {
          onSuccessSaveUserData?.call(false);
          return;
        }
        onSuccessSaveUserData?.call(true);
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

        onSuccessSaveUserData?.call(true);
      },
      failure: (error) {
        onFailureGetAccount?.call(error.description);
      },
    );
  }

  String? _validatePhone() {
    if (_valuePhone.isEmpty && _isVisiblePhone) return l10n.phoneInputError;
    if (Validator.isPhoneNumber(_valuePhone) == false && _isVisiblePhone) return l10n.phoneInputErrorNotValid;
  }

  String? _validateCrm() {
    if (_valueCRM.isEmpty && _isVisibleCRM) return l10n.crmInputError;
    if (_valueCRM.length < 8 && _isVisibleCRM) return l10n.crmInputErrorMessageNotValid;
  }
}
