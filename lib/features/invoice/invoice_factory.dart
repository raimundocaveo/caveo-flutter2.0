import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../api/routes/enterprise_routes.dart';
import '../../api/routes/invoices_routes.dart';
import '../../api/routes/profile_routes.dart';
import '../menu/use_cases/stop_billing_use_case.dart';
import '../profile/uses_cases/profile_use_case.dart';
import 'billing_date/invoice_date_view_controller.dart';
import 'billing_date/invoice_date_view_model.dart';
import 'invoice_list/invoice_list_view_controller.dart';
import 'invoice_list/invoice_list_view_model.dart';
import 'models/args_invoice_date.dart';
import 'use_cases/get_invoices_by_month_use_case.dart';

class InvoiceFactory {
  static const String invoiceListRoute = '/invoice_list';

  static StatefulWidget selectBillingDate({required ArgumentsInvoiceDate argumentsInvoiceDate}) {
    final viewModel = InvoiceDateViewModel(argumentsInvoiceDate: argumentsInvoiceDate);

    return InvoiceDateViewController(viewModel: viewModel);
  }

  static StatefulWidget invoiceList() {
    final profileRoutes = ProfileRoutes();
    final invoiceRoutes = InvoicesRoutes();
    final enterpriseRoutes = EnterpriseRoutes();
    final profileUseCase = ProfileUseCase(routes: profileRoutes);
    final getInvoicesUseCase = GetInvoicesByMonthUseCase(routes: invoiceRoutes);
    final stopBillingUseCase = StopBillingUserUseCase(routes: enterpriseRoutes);

    final viewModel = InvoiceListViewModel(
      invoiceByMonthUseCase: getInvoicesUseCase,
      stopBillingUseCase: stopBillingUseCase,
      profileUserCase: profileUseCase,
    );

    final key = kDebugMode ? UniqueKey() : null;

    return InvoiceListViewControlle(key: key, viewModel: viewModel);
  }
}
