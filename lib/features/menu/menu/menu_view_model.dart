import 'package:flutter/foundation.dart';

import '../../../shared/models/empresa_model.dart';
import '../../../shared/models/myself_model.dart';
import '../../../support/utils/session_manager.dart';
import '../../profile/uses_cases/profile_use_case.dart';
import '../use_cases/stop_billing_use_case.dart';
import 'menu_view_controller.dart';

class MenuViewModel extends MenuProtocol {
  late Myself _profile;
  bool _isLoading = true;

  final SessionManagerProtocol sessionManager;
  final ProfileUseCaseProtocol profileUserCase;
  final StopBillingUseCaseProtocol stopBillingUseCase;

  MenuViewModel({
    required this.sessionManager,
    required this.profileUserCase,
    required this.stopBillingUseCase,
  });

  @override
  bool get isLoading => _isLoading;

  @override
  String get crmNumber => _profile.crm ?? '';

  @override
  String get userPhotoUrl => _profile.avatarUrl ?? '';

  @override
  String get userName => _profile.name ?? '';

  @override
  String get cnpjNumber => _company?.documentNumber ?? '';

  @override
  bool get hasNotCompany => _profile.enterprises?.isEmpty ?? false;

  @override
  bool get isCompanyOpening => _profile.businessProfile == BusinessProfile.companyOpening;

  @override
  bool get dontHaveDocumentsCollected {
    return kDebugMode || !(_profile.documentsCollected ?? false);
  }

  @override
  void getProfile() {
    _setIsLoading(isLoading: true);
    profileUserCase.execute(
      success: (profile) {
        _profile = profile;
        // _switchValue = _company?.isProducing ?? true;
        _setIsLoading(isLoading: false);
      },
      failure: (error) {
        onFailureGetProfile?.call(error.description);
      },
    );
  }

  @override
  void didTapSignOut() {
    onTapSignOut?.call();
  }

  @override
  void removeSession() {
    sessionManager.removeSession();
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
    onTapRegistrationSteps?.call();
  }

  @override
  void didTapCustomers() {
    final businessProfile = _profile.businessProfile;
    final hasNotCompany = _company == null;

    if (hasNotCompany && businessProfile == BusinessProfile.companyOpening) {
      showStatusCompany?.call();
    } else if (hasNotCompany) {
      onTapCompanyRegister?.call();
    } else {
      onTapCustomers?.call();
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

  void _setIsLoading({required bool isLoading}) {
    _isLoading = isLoading;
    notifyListeners();
  }

  /// TODO: Remover depois que tiver pronto
  @override
  void didTapNps() {
    showNpsDialog?.call();
  }
}
