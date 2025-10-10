import 'package:flutter/cupertino.dart';

import '../../api/routes/profile_routes.dart';
import '../../shared/services/storage_service.dart';
import '../../support/utils/localize.dart';
import '../../support/utils/session_manager.dart';
import 'sign_in/sign_in_view_controller.dart';
import 'sign_in/sign_in_view_model.dart';
import 'use_cases/sign_in_use_case.dart';

class SessionFactory {
  static const String signInRoute = '/sign_in';

  static StatefulWidget signIn() {
    final routes = ProfileRoutes();
    final l10n = Localize.instance.l10n;
    final storageService =
        StorageService(SessionManager.instance.secureStorage);
    final sessionManager = SessionManager.instance;

    final signInUseCase = SignInUseCase(routes: routes);
    final viewModel = SignInViewModel(
      l10n: l10n,
      signInUseCase: signInUseCase,
      sessionManager: sessionManager,
      storageService: storageService,
    );

    return SignInViewController(key: ValueKey(viewModel), viewModel: viewModel);
  }
}
