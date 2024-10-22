import 'package:flutter/widgets.dart';

import '../../api/routes/payment_routes.dart';
import '../../api/routes/taxes_routes.dart';
import '../../support/remote_config/remote_config_provider.dart';
import '../../support/utils/localize.dart';
import 'letsbank_verification/letsbank_verification_view_controller.dart';
import 'letsbank_verification/letsbank_verification_view_model.dart';
import 'month_taxes/month_taxes_view_controller.dart';
import 'month_taxes/month_taxes_view_model.dart';
import 'overdue_taxes/overdue_taxes_view_controller.dart';
import 'overdue_taxes/overdue_taxes_view_model.dart';
import 'tax_details/tax_details_view_controller.dart';
import 'tax_details/tax_details_view_model.dart';
import 'use_cases/get_overdue_statements_use_case.dart';
import 'use_cases/get_taxes_by_id_use_case.dart';
import 'use_cases/get_taxes_by_month_use_case.dart';
import 'use_cases/get_taxes_by_year_use_case.dart';
import 'use_cases/pay_with_letsbank_use_case.dart';
import 'use_cases/reissue_tax_bill_ticket_use_case.dart';
import 'use_cases/send_sms_code_use_case.dart';
import 'use_cases/update_taxes_status_use_case.dart';
import 'year_taxes/year_taxes_view_controller.dart';
import 'year_taxes/year_taxes_view_model.dart';

export 'month_taxes/month_taxes_view_controller.dart';
export 'tax_details/tax_details_view_controller.dart';
export 'year_taxes/year_taxes_view_controller.dart';

class TaxesFactory {
  static const String verificationRoute = '/verification';

  static StatefulWidget overdueTaxes() {
    final l10n = Localize.instance.l10n;
    final paymentRoutes = PaymentRoutes();
    final taxesRoutes = TaxesRoutes();
    final remoteConfig = RemoteConfigProvider.instance;
    final getOverdueTaxesUseCase = GetOverdueTaxesUseCase(routes: paymentRoutes, remoteConfig: remoteConfig);
    final reissueTaxBillTicketUseCase = ReissueTaxBillTicketUseCase(routes: taxesRoutes);
    final viewModel = OverdueTaxesViewModel(l10n: l10n, getOverdueTaxesUseCase: getOverdueTaxesUseCase, reissueTaxBillTicketUseCase: reissueTaxBillTicketUseCase);

    return OverdueTaxesViewController(
      key: ValueKey(viewModel),
      viewModel: viewModel,
    );
  }

  static StatefulWidget monthTaxes() {
    final routes = TaxesRoutes();
    final l10n = Localize.instance.l10n;
    final getTaxesByMonthUseCase = GetTaxesByMonthUseCase(routes: routes);
    final updateTaxesStatusUseCase = UpdateTaxesStatusUseCase(routes: routes);
    final reissueTaxBillTicketUseCase = ReissueTaxBillTicketUseCase(routes: routes);
    final viewModel = MonthTaxesViewModel(
      l10n: l10n,
      getTaxesByMonthUseCase: getTaxesByMonthUseCase,
      updateTaxesStatusUseCase: updateTaxesStatusUseCase,
      reissueTaxBillTicketUseCase: reissueTaxBillTicketUseCase,
    );

    return MonthTaxesViewController(key: ValueKey(viewModel), viewModel: viewModel);
  }

  static StatefulWidget yearTaxes({required DateTime year}) {
    final routes = TaxesRoutes();
    final useCase = GetTaxesByYearUseCase(routes: routes);
    final viewModel = YearTaxesViewModel(year: year, getTaxesByYearUseCase: useCase);

    return YearTaxesViewController(viewModel: viewModel);
  }

  static StatefulWidget taxDetails(String? id) {
    final routes = TaxesRoutes();
    final l10n = Localize.instance.l10n;
    final useCase = GetTaxesByIdUseCase(routes: routes);
    final payWithLetsbankUseCase = PayWithLetsbankUseCase(routes: routes);
    final updateTaxesStatusUseCase = UpdateTaxesStatusUseCase(routes: routes);
    final reissueTaxBillTicketUseCase = ReissueTaxBillTicketUseCase(routes: routes);
    final viewModel = TaxDetailsViewModel(
      idTax: id,
      l10n: l10n,
      getTaxesByIdUseCase: useCase,
      payWithLetsbankUseCase: payWithLetsbankUseCase,
      updateTaxesStatusUseCase: updateTaxesStatusUseCase,
      reissueTaxBillTicketUseCase: reissueTaxBillTicketUseCase,
    );

    return TaxDetailsViewController(key: ValueKey(viewModel), viewModel: viewModel);
  }

  static StatefulWidget letsbankVerification(String id) {
    final routes = TaxesRoutes();
    final l10n = Localize.instance.l10n;
    final sendSmsCodeUseCase = SendSmsCodeUseCase(routes: routes);
    final viewModel = LetsbankVerificationViewModel(
      l10n: l10n,
      enterpriseId: id,
      sendSmsCodeUseCase: sendSmsCodeUseCase,
    );

    return LetsbankVerificationViewController(viewModel: viewModel);
  }
}
