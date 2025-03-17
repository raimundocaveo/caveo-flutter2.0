import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../api/routes/banking_routes.dart';
import '../../api/routes/enterprise_routes.dart';
import '../../api/routes/profile_routes.dart';
import '../../api/routes/registration_routes.dart';
import '../../api/routes/signature_routes.dart';
import '../../support/remote_config/remote_config_provider.dart';
import '../../support/utils/launch_url_provider.dart';
import '../../support/utils/session_manager.dart';
import '../banking/use_cases/get_bank_account_status_use_case.dart';
import '../profile/uses_cases/profile_use_case.dart';
import 'menu/menu_view_controller.dart';
import 'menu/menu_view_model.dart';
import 'registration_steps/registration_steps_view_controller.dart';
import 'registration_steps/registration_steps_view_model.dart';
import 'signature/signature_view_controller.dart';
import 'signature/signature_view_model.dart';
import 'use_cases/get_link_signature_use_case.dart';
import 'use_cases/get_step_use_case.dart';
import 'use_cases/get_whats_app_url_use_case.dart';
import 'use_cases/send_agreement_use_case.dart';
import 'use_cases/stop_billing_use_case.dart';

class MenuFactory {
  static const String menuRoute = '/menu';

  static StatefulWidget registrationSteps() {
    final profileRoutes = ProfileRoutes();
    final registrationRoutes = RegistrationRoutes();

    final launchUrlProvider = LaunchUrlProvider();
    final remoteConfig = RemoteConfigProvider.instance;
    final getStepUseCase = GetStepUseCase(routes: registrationRoutes);
    final profileAccountUseCase = ProfileUseCase(routes: profileRoutes);
    final sendAgreementUserCase = SendAgreementUseCase(routes: profileRoutes);
    final getWhatsAppUrlUseCase = GetWhatsAppUrlUseCase(routes: profileRoutes);

    final viewModel = RegistrationStepsViewModel(
      remoteConfig: remoteConfig,
      getStepUseCase: getStepUseCase,
      launchUrlProvider: launchUrlProvider,
      profileAccountUseCase: profileAccountUseCase,
      sendAgreementUserCase: sendAgreementUserCase,
      getWhatsAppUrlUseCase: getWhatsAppUrlUseCase,
    );

    return RegistrationStepsViewController(viewModel: viewModel);
  }

  static StatefulWidget signature() {
    final routes = SignatureRoutes();
    final getLinkSignatureUseCase = GetLinkSignatureUseCase(routes: routes);
    final viewModel = SignatureViewModel(getLinkSignatureUseCase: getLinkSignatureUseCase);

    return SignatureViewController(viewModel: viewModel);
  }

  static StatefulWidget menu() {
    final profileRoutes = ProfileRoutes();
    final enterpriseRoutes = EnterpriseRoutes();
    final sessionManager = SessionManager.instance;
    final profileUseCase = ProfileUseCase(routes: profileRoutes);
    final bankingRoutes = BankingRoutes();

    final stopBillingUseCase = StopBillingUserUseCase(routes: enterpriseRoutes);
    final getBankAccountStatusUseCase = GetBankAccountStatusUseCase(routes: bankingRoutes);

    final viewModel = MenuViewModel(
      profileUserCase: profileUseCase,
      sessionManager: sessionManager,
      stopBillingUseCase: stopBillingUseCase,
      getBankAccountStatusUseCase: getBankAccountStatusUseCase
    );

    final key = kDebugMode ? UniqueKey() : null;

    return MenuViewController(key: key, viewModel: viewModel);
  }
}
