import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../shared/models/myself_model.dart';
import '../../../shared/utils/validators.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../uses_cases/profile_save_crm_use_case.dart';
import '../uses_cases/profile_save_phone_use_case.dart';
import '../uses_cases/profile_use_case.dart';
import 'profile_account_view_controller.dart';

class ProfileAccountViewModel extends ProfileAccountProtocol {
  //Properties private
  String? _errorText;
  String _valueCRM = '';
  bool _previousCrm = false;
  bool _previousPhone = false;
  bool _isLoading = false;
  String _valuePhone = '';
  bool _visibleCRM = false;
  bool _visiblePhone = false;
  Myself _account = Myself();

  final ProfileUseCaseProtocol profileAccountUseCase;
  final ProfileSaveInfoPhoneUseCaseProtocol profileSavePhone;
  final ProfileSaveInfoCrmUseCaseProtocol profileSaveInfoCrmUseCase;

  ProfileAccountViewModel({
    required this.profileSavePhone,
    required this.profileAccountUseCase,
    required this.profileSaveInfoCrmUseCase,
  });

  //Getters
  @override
  String get documentNumber => '';

  @override
  bool get isLoading => _isLoading;

  @override
  bool get visibleCRM => _visibleCRM;

  @override
  String get newValueCRM => _valueCRM;

  @override
  String get crm => _account.crm ?? '';

  @override
  String get name => _account.name ?? '';

  @override
  String get newValuePhone => _valuePhone;

  @override
  String? get errorText => _errorText;

  @override
  bool get visiblePhone => _visiblePhone;

  @override
  String get email => _account.email ?? '';

  @override
  String get phone => _account.phone ?? '';

  @override
  String get enterpriseName => _account.enterprises?.first.name ?? '';

  //Public Methods
  @override
  void getAccount() {
    _setLoading(true);
    profileAccountUseCase.execute(
      success: (myself) {
        _account = myself;
        notifyListeners();
        _setLoading(false);
      },
      failure: (error) {
        onGetFailure?.call(error.description);
        _setLoading(false);
      },
    );
  }

  @override
  MaskTextInputFormatter get formatterPhone {
    return MaskTextInputFormatter(mask: Constants.phoneMask, filter: {'0': RegExp(r'[0-9]')});
  }

  @override
  void onTapEditCRM() {
    setPreviousCrm(!_previousCrm);
    setVisibleCRM(_visibleCRM);
  }

  @override
  void onTapEditPhone() {
    setPreviousPhone(!_previousPhone);
    setVisiblePhone(_visiblePhone);
  }

  @override
  void updateCRMNumber(String value) {
    _valueCRM = value;
  }

  @override
  void updatePhoneNumber(String value) {
    _valuePhone = value;
  }

  @override
  void validateFields() {
    final l10n = Localize.instance.l10n;
    final phoneVisibleEmpty = _valuePhone.isEmpty && visiblePhone;
    final crmVisibleEmpty = _valueCRM.isEmpty && visibleCRM;
    final isPhone = Validator.isPhoneNumber(_valuePhone);

    if (phoneVisibleEmpty || crmVisibleEmpty) {
      errorMessage?.call();
      return;
    }
    if (!isPhone && visiblePhone) {
      _errorText = l10n.phoneInputErrorMessage;
      notifyListeners();
      return;
    }
    saveInfo();
  }

  @override
  bool previous() {
    if (_previousCrm || _previousPhone) {
      tryPrevious?.call();
      return false;
    }
    return true;
  }

  @override
  void saveInfo() {
    if (_valueCRM != '') saveInfoCrm();
    if (_valuePhone != '') saveInfoPhone();
  }

  //Private Methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void setVisibleCRM(bool visible) {
    _visibleCRM = !visible;
    notifyListeners();
  }

  void setVisiblePhone(bool visible) {
    _visiblePhone = !visible;
    notifyListeners();
  }

  void saveInfoCrm() {
    _setLoading(true);
    profileSaveInfoCrmUseCase.execute(
      crm: _valueCRM,
      success: () {
        _setLoading(false);

        onSuccessSave?.call();
      },
      failure: (error) {
        onGetFailure?.call(error.description);
      },
    );
  }

  void saveInfoPhone() {
    _setLoading(true);
    profileSavePhone.execute(
      phone: _valuePhone,
      success: () {
        _setLoading(false);

        onSuccessSave?.call();
      },
      failure: (error) {
        onGetFailure?.call(error.description);
      },
    );
  }

  void setPreviousCrm(bool value) {
    _previousCrm = value;
    notifyListeners();
  }

  void setPreviousPhone(bool value) {
    _previousPhone = value;
    notifyListeners();
  }
}
