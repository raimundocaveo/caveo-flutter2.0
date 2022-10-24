import 'package:flutter/material.dart';

import '../../shared/models/fatura_model.dart';
import 'billing_date/invoice_date_view_controller.dart';
import 'billing_date/invoice_date_view_model.dart';

class InvoiceFactory {
  static StatefulWidget selectBillingDate({required Fatura invoice}) {
    final viewModel = InvoiceDateViewModel(invoice: invoice);

    return InvoiceDateViewController(viewModel: viewModel);
  }
}
