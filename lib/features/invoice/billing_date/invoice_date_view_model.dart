import 'package:flutter/material.dart';

import '../../../shared/models/fatura_model.dart';
import 'invoice_date_view_controller.dart';

enum DateMode { now, future }

class InvoiceDateViewModel extends InvoiceDateProtocol {
  final Fatura invoice;
  DateMode dateMode = DateMode.now;

  InvoiceDateViewModel({@required this.invoice});

  @override
  Fatura get invoiceResume => invoice;

  @override
  void changeStatus(DateMode mode) {
    dateMode = mode;

    notifyListeners();
  }

  @override
  void changeDateBilling(DateTime date) {
    invoice.expectedDate = date.toIso8601String();
  }

  @override
  DateMode get radioState => dateMode;

  @override
  void didTapNextStep() {
    onTapNextStep?.call(invoice);
  }
}
