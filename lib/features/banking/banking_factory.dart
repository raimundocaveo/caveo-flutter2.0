import 'package:flutter/widgets.dart';

import '../../api/routes/payment_routes.dart';
import '../../support/remote_config/remote_config_provider.dart';
import '../taxes/use_cases/get_overdue_statements_use_case.dart';
import '../taxes/use_cases/get_taxes_by_status_use_case.dart';
import 'list_taxes/list_taxes_view_controller.dart';
import 'list_taxes/list_taxes_view_model.dart';
import 'pay_taxes/pay_taxes_view_controller.dart';
import 'pay_taxes/pay_taxes_view_model.dart';
import 'pay_taxes_confirmation/pay_taxes_confirmation_view_controller.dart';
import 'pay_taxes_confirmation/pay_taxes_confirmation_view_model.dart';
import 'tax_details/taxes_details_confirmation_view_controller.dart';
import 'tax_details/taxes_details_confirmation_view_model.dart';

class BankingFactory {
  static const String listTaxesRoute = '/list_taxes';
  static const String payTaxesRoute = '/pay_taxes';
  static const String payTaxesConfirmationRoute = '/pay_taxes_confirmation';
  static const String taxDetailRoute = '/tax_detail';

  static StatefulWidget taxesList() {
    final paymentRoutes = PaymentRoutes();
    final remoteConfig = RemoteConfigProvider.instance;
    final getOverdueTaxesUseCase = GetOverdueTaxesUseCase(
        routes: paymentRoutes, remoteConfig: remoteConfig);
    final getTaxesByStatusUseCase =
        GetTaxesByStatusUseCase(routes: paymentRoutes);

    final viewModel = ListTaxexsViewModel(
      getOverdueTaxesUseCase: getOverdueTaxesUseCase,
      getTaxesByStatusUseCase: getTaxesByStatusUseCase,
    );

    return ListTaxesViewController(viewModel: viewModel);
  }

  static StatefulWidget payTaxes() {
    final viewModel = PayTaxesViewModel();

    return PayTaxesViewController(viewModel: viewModel);
  }

  static StatefulWidget payTaxesConfirmation() {
    final viewModel = PayTaxesConfirmationViewModel();

    return PayTaxesConfirmationViewController(viewModel: viewModel);
  }

  static StatefulWidget taxDetail() {
    final viewModel = TaxDetailViewModel();

    return TaxDetailViewController(viewModel: viewModel);
  }
}
