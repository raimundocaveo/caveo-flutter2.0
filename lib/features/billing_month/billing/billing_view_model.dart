import 'package:flutter/material.dart';
import 'package:internet_file/internet_file.dart';
import 'package:pdfx/pdfx.dart';

import 'billing_view_controller.dart';

class BillingMonthViewModel extends BillingMonthProtocol {
  final String pdf;

  BillingMonthViewModel({@required this.pdf});

  @override
  PdfController pdfController() {
    return PdfController(document: PdfDocument.openData(InternetFile.get(pdf)));
  }

  @override
  void exit(BuildContext context) {
    Navigator.pop(context);
  }

  @override
  void onTapDownload() {
    onTapDownloadFile?.call();
  }
}
