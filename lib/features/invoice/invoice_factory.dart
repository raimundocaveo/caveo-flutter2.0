import 'package:flutter/material.dart';

import 'billing_date/invoice_date_view_controller.dart';
import 'billing_date/invoice_date_view_model.dart';
import 'models/args_invoice_date.dart';

class InvoiceFactory {
  static StatefulWidget selectBillingDate({required ArgumentsInvoiceDate argumentsInvoiceDate}) {
    final viewModel = InvoiceDateViewModel(argumentsInvoiceDate: argumentsInvoiceDate);

    return InvoiceDateViewController(viewModel: viewModel);
  }
}
