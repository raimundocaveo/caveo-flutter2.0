import 'package:flutter/material.dart';

import '../../../shared/models/fatura_model.dart';
import 'invoice_date_view_controller.dart';

enum DateMode { now, future }

class InvoiceDateViewModel extends InvoiceDateProtocol {
  final Fatura invoice;
  DateTime _date = DateTime.now();
  DateMode dateMode = DateMode.now;

  InvoiceDateViewModel({@required this.invoice});

  @override
  Fatura get invoiceResume => invoice;

  @override
  DateTime get date => _date;

  @override
  DateMode get radioState => dateMode;

  @override
  void changeStatus(DateMode mode) {
    dateMode = mode;
    notifyListeners();
  }

  @override
  void changeDateBilling(DateTime date) {
    _date = date;

    invoice.expectedDate = _date.toIso8601String();
  }

  @override
  void didTapNextStep() {
    invoice.expectedDate ??= _date.toIso8601String();
    onTapNextStep?.call(invoice);
  }

  @override
  void verifyNullDatePicker(DateTime date) {
    if (date == null) {
      changeStatus(DateMode.now);
      changeDateBilling(DateTime.now());
    }
    changeDateBilling(date);
  }
}
