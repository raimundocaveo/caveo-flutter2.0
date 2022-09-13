import 'package:flutter/foundation.dart';

import '../../../shared/models/fatura_model.dart';
import '../../../shared/utils/date_format_utils.dart';
import 'invoice_date_view_controller.dart';

enum DateMode { now, future }

class InvoiceDateViewModel extends InvoiceDateProtocol {
  @override
  final Fatura fatura;
  DateMode dateMode = DateMode.now;

  InvoiceDateViewModel({@required this.fatura});

  @override
  Fatura get faturaResume => fatura;

  @override
  void changeStatus(DateMode mode) {
    dateMode = mode;

    notifyListeners();
  }

  @override
  void changeDateBilling(DateTime date) {
    fatura.invoiceDay = DateFormatUtils.dMMMY(date.toIso8601String());
  }

  @override
  DateMode get radioState => dateMode;
}
