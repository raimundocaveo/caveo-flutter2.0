import 'package:flutter/material.dart';

import '../../../api/routes/query_tools_routes.dart';
import '../../../support/utils/localize.dart';
import '../register_company_view_controller.dart';
import '../register_company_view_model.dart';

class RegisterCompanyFactory {
  static const String route = '/register_company';

  static StatefulWidget registerCompany() {
    final l10n = Localize.instance.l10n;
    final routes = QueryToolsRoutes();
    final pageControllerPageView = PageController();
    final viewModel = RegisterCompanyViewModel(l10n: l10n, pageControllerPageView: pageControllerPageView);

    return RegisterCompanyViewController(viewModel: viewModel);
  }
}
