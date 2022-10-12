import 'package:flutter/material.dart';
import 'package:internet_file/internet_file.dart';
import 'package:pdfx/pdfx.dart';

import 'billing_month/billing_month_view_controller.dart';
import 'billing_month/billing_month_view_model.dart';

class BillingMonthFactory {
  static StatefulWidget billing({required String url}) {
    final controller = PdfController(
      document: PdfDocument.openData(InternetFile.get(url)),
    );

    final viewModel = BillingMonthViewModel(controller: controller);

    return BillingMonthViewController(viewModel: viewModel);
  }
}
