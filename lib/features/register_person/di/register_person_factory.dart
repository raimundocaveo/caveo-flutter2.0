import 'package:flutter/material.dart';

import '../../../api/routes/client_routes.dart';
import '../../../api/routes/query_tools_routes.dart';
import '../../../support/utils/localize.dart';
import '../register_person_view_controller.dart';
import '../register_person_view_model.dart';
import '../use_cases/get_zip_code_use_case.dart';
import '../use_cases/save_person_use_case.dart';

class RegisterPersonFactory {
  static const String route = '/register_physical_person';

  static StatefulWidget registerPhysicalPerson() {
    final l10n = Localize.instance.l10n;
    final routes = QueryToolsRoutes();
    final clientRoutes = ClientRoutes();
    final pageControllerPageView = PageController();
    final getZipCodeUseCase = GetZipCodeUseCase(routes: routes);
    final savePersonUseCase = SavePersonUseCase(routes: clientRoutes);
    final viewModel = RegisterPersonViewModel(
      l10n: l10n,
      getZipCodeUseCase: getZipCodeUseCase,
      savePersonUseCase: savePersonUseCase,
      pageControllerPageView: pageControllerPageView,
    );

    return RegisterPersonViewController(viewModel: viewModel);
  }
}
