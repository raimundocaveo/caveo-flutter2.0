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
  String? _errorTextPhone;
  String? _errorTextCrm;
  String _valueCRM = '';
  bool _isLoading = false;
  String _valuePhone = '';
  bool _visibleCRM = false;
  Myself _account = Myself();
  bool _visiblePhone = false;
  bool _isPreviousCrm = false;
  bool _isPreviousPhone = false;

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
  bool get isVisibleCRM => _visibleCRM;

  @override
  String get newValueCRM => _valueCRM;

  @override
  String get crm => _account.crm ?? '';

  @override
  String get name => _account.name ?? '';

  @override
  String get newValuePhone => _valuePhone;

  @override
  String? get errorTextPhone => _errorTextPhone;

  @override
  String? get errorTextCrm => _errorTextCrm;

  @override
  bool get isVisiblePhone => _visiblePhone;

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
    return MaskTextInputFormatter(mask: Constants.phoneMask, filter: {'0': RegExp(Constants.regexPhoneNumber)});
  }

  @override
  void onTapEditCRM() {
    _setPreviousCrm(_isPreviousCrm);
    _setVisibleCRM(_visibleCRM);
  }

  @override
  void onTapEditPhone() {
    _setPreviousPhone(!_isPreviousPhone);
    _setVisiblePhone(_visiblePhone);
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
  bool previous() {
    if (_isPreviousCrm || _isPreviousPhone) {
      tryPrevious?.call();
      return false;
    }
    return true;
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
    _visibleCRM = !visible;
    notifyListeners();
  }

  void _setVisiblePhone(bool visible) {
    _visiblePhone = !visible;
    notifyListeners();
  }

  @override
  void updateAllData() {
    if (_valueCRM.isEmpty && _visibleCRM) {
      _errorTextCrm = 'Campo de crm vazio';
      notifyListeners();
    }

    if (_valuePhone.isEmpty && _visiblePhone) {
      _errorTextPhone = 'Campo de telefone vazio';
      notifyListeners();
    }
    if (_valueCRM.isNotEmpty && _valueCRM.length == 8) {
      _saveInfoCrm();
      _valueCRM = '';
      _visibleCRM = false;
      _errorTextCrm = null;
    }
    final isPhone = Validator.isPhoneNumber(_valuePhone);
    if (_valuePhone.isNotEmpty && isPhone) {
      _saveInfoPhone();
      _valuePhone = '';
      _visiblePhone = false;
      _errorTextPhone = null;
    }

    if (!Validator.isPhoneNumber(_valuePhone) && _visiblePhone) {
      _errorTextPhone = 'Insira um telefone válido';
      notifyListeners();
    }

    if (_valueCRM.length < 8 && _visibleCRM) {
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

        onSuccessSave?.call();
      },
      failure: (error) {
        onGetFailure?.call(error.description);
      },
    );
  }

  void _saveInfoPhone() {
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

  void _setPreviousCrm(bool value) {
    _isPreviousCrm = value;
    notifyListeners();
  }

  void _setPreviousPhone(bool value) {
    _isPreviousPhone = value;
    notifyListeners();
  }
}
