import 'package:flutter/widgets.dart';

import '../../api/routes/profile_routes.dart';
import '../../support/utils/localize.dart';
import 'profile_account/profile_account_view_controller.dart';
import 'profile_account/profile_account_view_model.dart';
import 'uses_cases/profile_save_crm_use_case.dart';
import 'uses_cases/profile_save_phone_use_case.dart';
import 'uses_cases/profile_use_case.dart';

class ProfileAccountFactory {
  static String route = '/profile_account';

  static StatefulWidget profileAccount() {
    final routes = ProfileRoutes();
    final l10n = Localize.instance.l10n;
    final profileAccountUseCase = ProfileUseCase(routes: routes);
    final profileSaveInfoCrmUseCase = ProfileSaveInfoCrmUseCase(routes: routes);
    final profileSaveInfoPhoneUseCase = ProfileSaveInfoPhoneUseCase(routes: routes);

    final viewModel = ProfileAccountViewModel(
      l10n: l10n,
      profileAccountUseCase: profileAccountUseCase,
      profileSavePhone: profileSaveInfoPhoneUseCase,
      profileSaveInfoCrmUseCase: profileSaveInfoCrmUseCase,
    );

    return ProfileViewController(viewModel: viewModel, key: ValueKey(viewModel));
  }
}
