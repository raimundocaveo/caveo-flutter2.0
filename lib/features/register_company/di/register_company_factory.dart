import 'package:flutter/material.dart';

import '../../../api/routes/client_routes.dart';
import '../../../api/routes/query_tools_routes.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../models/register_arguments.dart';
import '../register_company_view_controller.dart';
import '../register_company_view_model.dart';
import '../use_cases/get_company_use_case.dart';
import '../use_cases/save_company_use_case.dart';

class RegisterCompanyFactory {
  static const String route = '/register_company';

  static StatefulWidget registerCompany({required RegisterArguments registerArguments}) {
    final l10n = Localize.instance.l10n;
    final clientRoutes = ClientRoutes();
    final routes = QueryToolsRoutes();
    final getCompanyDataUseCase = GetCompanyDataUseCase(routes: routes);
    final saveCompanyUseCase = SaveCompanyUseCase(routes: clientRoutes);
    final pageController = PageController(initialPage: registerArguments.formPosition);
    final viewModel = RegisterCompanyViewModel(
      l10n: l10n,
      saveCompanyUseCase: saveCompanyUseCase,
      pageController: pageController,
      getCompanyDataUseCase: getCompanyDataUseCase,
      companyData: registerArguments.companyData,
    );

    return RegisterCompanyViewController(key: Constants.debugUniqueKey, viewModel: viewModel);
  }
}
