import 'package:flutter/material.dart';

import '../../../shared/models/fatura_model.dart';
import '../../../support/extensions/double_formatter.dart';
import '../models/args_invoice_date.dart';
import 'invoice_date_view_controller.dart';

enum DateMode { now, future }

class InvoiceDateViewModel extends InvoiceDateProtocol {
  final ArgumentsInvoiceDate argumentsInvoiceDate;
  DateTime _date = DateTime.now();
  DateMode dateMode = DateMode.now;

  InvoiceDateViewModel({required this.argumentsInvoiceDate});

  @override
  Fatura get invoiceResume => argumentsInvoiceDate.invoice;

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

    argumentsInvoiceDate.invoice.expectedDate = _date.toIso8601String();

    ChangeNotifier();
  }

  @override
  void didTapNextStep() {
    argumentsInvoiceDate.invoice.expectedDate ??= _date.toIso8601String();

    if (argumentsInvoiceDate.isEditable) {
      oTapEditView?.call(argumentsInvoiceDate.invoice.expectedDate ?? '');
    } else {
      onTapNextStep?.call(argumentsInvoiceDate.invoice);
    }
  }

  @override
  void verifyNullDatePicker(DateTime? date) {
    if (date == null) {
      changeStatus(DateMode.now);
      changeDateBilling(DateTime.now());
    } else {
      changeDateBilling(date);
      changeStatus(DateMode.future);
    }
  }

  @override
  String get clientName => argumentsInvoiceDate.invoice.client?.name ?? '';

  @override
  String get invoiceAmount {
    final amount = argumentsInvoiceDate.invoice.total ?? 0.0;

    return amount.toMoney();
  }

  @override
  bool get isDisabledButton => false;
}
