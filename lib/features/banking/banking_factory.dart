import 'package:flutter/widgets.dart';

import 'list_taxes/list_taxes_view_controller.dart';
import 'list_taxes/list_taxes_view_model.dart';

class BankingFactory {
  static const String listTaxesRoute = '/list_taxes';

  static StatefulWidget taxesList() {
    final viewModel = ListTaxexsViewModel();

    return ListTaxesViewController(viewModel: viewModel);
  }
}
