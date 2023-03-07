import '../../../shared/models/empresa_model.dart';
import '../../../shared/models/myself_model.dart';
import '../../profile/uses_cases/profile_use_case.dart';
import '../use_cases/stop_billing_use_case.dart';
import 'menu_view_controller.dart';

class MenuViewModel extends MenuProtocol {
  late Myself _profile;
  bool _isLoading = true;
  bool _isLoadingSwitch = false;
  bool _switchValue = false;

  final StopBillingUseCaseProtocol stopBillingUseCase;
  final ProfileUseCaseProtocol profileUserCase;

  MenuViewModel({
    required this.stopBillingUseCase,
    required this.profileUserCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  bool get switchValue => _switchValue;

  @override
  String get crmNumber => _profile.crm ?? '';

  @override
  String get userPhotoUrl => _profile.avatarUrl ?? '';

  @override
  String get userName => _profile.name ?? '';

  @override
  String get cnpjNumber => _company?.documentNumber ?? '';

  @override
  bool get isLoadingSwitch => _isLoadingSwitch;

  @override
  bool get hasNotCompany => _profile.enterprises?.isEmpty ?? false;

  @override
  void didTapSwitch(bool? state) {
    _isLoadingSwitch = true;
    notifyListeners();
    _stopBilling();
  }

  @override
  void getProfile() {
    _setIsLoading(isLoading: true);
    profileUserCase.execute(
      success: (profile) {
        _profile = profile;
        _switchValue = _company?.isProducing ?? true;
        _setIsLoading(isLoading: false);
      },
      failure: (error) {
        onFailureGetProfile?.call(error.description);
      },
    );
  }

  @override
  void didTapMoreInformations() {
    onTapMoreInformations?.call();
  }

  @override
  void didTapSignOut() {
    onTapSignOut?.call();
  }

  @override
  void didTapBank() {
    onTapBank?.call();
  }

  @override
  void didTapHelpMe() {
    onTapHelpMe?.call();
  }

  @override
  void didTapMyData() {
    onTapMyData?.call();
  }

  @override
  void didTapSendDocuments() {
    onTapSendDocuments?.call(_profile);
  }

  @override
  void didTapSign() {
    onTapSign?.call();
  }

  @override
  void didTapCompanyRegistration() {
    onTapCompanyRegistration?.call();
  }

  @override
  void didTapCustomers() {
    if (_company != null) {
      onTapCustomers?.call();
    } else {
      onTapCompanyRegister?.call();
    }
  }

  @override
  void didTapMyWallet() {
    var enterpriseId = '';
    if (_profile.enterprises?.isNotEmpty ?? false) {
      enterpriseId = _profile.enterprises?.first.id ?? '';
    }
    onTapMyWallet?.call(enterpriseId);
  }

  @override
  void didTapCompanyWallet() {
    if (_company?.enterpriseDocument?.isNotEmpty ?? false) {
      onTapCompanyWallet?.call(_company?.id ?? '');
    } else {
      showEmptyWalletDialog?.call();
    }
  }

  //Private Methods
  Empresa? get _company {
    if (_profile.enterprises?.isNotEmpty ?? false) return _profile.enterprises?.first;
  }

  void _stopBilling() {
    stopBillingUseCase.execute(
      id: _company?.id ?? '',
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

  void _setIsLoading({required bool isLoading}) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
