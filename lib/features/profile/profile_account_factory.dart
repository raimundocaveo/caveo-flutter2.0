import 'package:flutter/widgets.dart';

import '../../api/routes/enterprise_routes.dart';
import '../../api/routes/profile_routes.dart';
import '../../support/utils/localize.dart';
import '../menu/use_cases/stop_billing_use_case.dart';
import 'profile_account/profile_account_view_controller.dart';
import 'profile_account/profile_account_view_model.dart';
import 'uses_cases/profile_save_phone_use_case.dart';
import 'uses_cases/profile_use_case.dart';

class ProfileAccountFactory {
  static String route = '/profile_account';

  static StatefulWidget profileAccount() {
    final routes = ProfileRoutes();
    final enterpriseRoutes = EnterpriseRoutes();
    final l10n = Localize.instance.l10n;
    final profileAccountUseCase = ProfileUseCase(routes: routes);
    final stopBillingUseCase = StopBillingUserUseCase(routes: enterpriseRoutes);

    final profileUpdateDataUserUseCase = ProfileUpdateDataUserUseCase(routes: routes);

    final viewModel = ProfileAccountViewModel(
      l10n: l10n,
      stopBillingUseCase: stopBillingUseCase,
      profileAccountUseCase: profileAccountUseCase,
      profileUpdateDataUserUseCase: profileUpdateDataUserUseCase,
    );

    return ProfileViewController(viewModel: viewModel, key: ValueKey(viewModel));
  }
}
