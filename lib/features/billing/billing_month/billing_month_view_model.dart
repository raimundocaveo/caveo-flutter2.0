import 'package:pdfx/pdfx.dart';

import 'billing_month_view_controller.dart';

class BillingMonthViewModel extends BillingMonthProtocol {
  final PdfController controller;

  BillingMonthViewModel({required this.controller});

  @override
  PdfController get pdfController => controller;
}
