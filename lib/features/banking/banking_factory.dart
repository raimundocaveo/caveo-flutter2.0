import 'package:flutter/widgets.dart';

import '../../api/routes/banking_routes.dart';
import '../../api/routes/payment_routes.dart';
import '../../api/routes/taxes_routes.dart';
import '../../support/remote_config/remote_config_provider.dart';
import '../taxes/use_cases/get_current_month_taxes_by_status_use_case.dart';
import '../taxes/use_cases/get_overdue_statements_use_case.dart';
import '../taxes/use_cases/get_taxes_by_id_use_case.dart';
import 'list_taxes/list_taxes_view_controller.dart';
import 'list_taxes/list_taxes_view_model.dart';
import 'pay_taxes/pay_taxes_view_controller.dart';
import 'pay_taxes/pay_taxes_view_model.dart';
import 'pay_taxes_confirmation/pay_taxes_confirmation_view_controller.dart';
import 'pay_taxes_confirmation/pay_taxes_confirmation_view_model.dart';
import 'tax_details/taxes_details_confirmation_view_controller.dart';
import 'tax_details/taxes_details_confirmation_view_model.dart';
import 'transfer_request/transfer_request_view_controller.dart';
import 'transfer_request/transfer_request_view_model.dart';
import 'use_cases/get_paid_payments_summary_use_case.dart';
import 'use_cases/get_payment_summary_use_case.dart';
import 'use_cases/get_provisioned_taxes_total_use_case.dart';

class BankingFactory {
  static const String listTaxesRoute = '/list_taxes';
  static const String payTaxesRoute = '/pay_taxes';
  static const String payTaxesConfirmationRoute = '/pay_taxes_confirmation';
  static const String taxDetailRoute = '/tax_detail';
  static const String transferRoute = '/transfer';

  static StatefulWidget taxesList() {
    final paymentRoutes = PaymentRoutes();
    final bankingRoutes = BankingRoutes();
    final remoteConfig = RemoteConfigProvider.instance;
    final getOverdueTaxesUseCase = GetOverdueTaxesUseCase(
        routes: paymentRoutes, remoteConfig: remoteConfig);
    final getCurrentMonthTaxesUseCase =
        GetCurrentMonthTaxesByStatusUseCase(routes: bankingRoutes);
    final getProvisionedTaxesTotalUseCase =
        GetProvisionedTaxesTotalUseCase(routes: bankingRoutes);

    final viewModel = ListTaxexsViewModel(
      getOverdueTaxesUseCase: getOverdueTaxesUseCase,
      getCurrentMonthTaxesUseCase: getCurrentMonthTaxesUseCase,
      getProvisionedTaxesTotalUseCase: getProvisionedTaxesTotalUseCase,
    );

    return ListTaxesViewController(viewModel: viewModel);
  }

  static StatefulWidget payTaxes() {
    final bankingRoutes = BankingRoutes();

    final getPaymentSummaryUseCase =
        GetPaymentSummaryUseCase(routes: bankingRoutes);

    final viewModel = PayTaxesViewModel(
      getPaymentSummaryUseCase: getPaymentSummaryUseCase,
    );

    return PayTaxesViewController(viewModel: viewModel);
  }

  static StatefulWidget payTaxesConfirmation() {
    final bankingRoutes = BankingRoutes();

    final getPaidPaymentsSummaryUseCase =
        GetPaidPaymentsSummaryUseCase(routes: bankingRoutes);

    final viewModel = PayTaxesConfirmationViewModel(
        getPaidPaymentsSummaryUseCase: getPaidPaymentsSummaryUseCase);

    return PayTaxesConfirmationViewController(viewModel: viewModel);
  }

  static StatefulWidget taxDetail(String taxId) {
    final taxesRoutes = TaxesRoutes();

    final getTaxesByIdUseCase = GetTaxesByIdUseCase(routes: taxesRoutes);

    final viewModel = TaxDetailViewModel(taxId, getTaxesByIdUseCase);

    return TaxDetailViewController(viewModel: viewModel);
  }

  static StatefulWidget transferRequest() {
    final viewModel = TransferRequestViewModel();

    return TransferRequestViewController(viewModel: viewModel);
  }
}
