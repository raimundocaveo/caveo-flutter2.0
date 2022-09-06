import 'package:internet_file/internet_file.dart';
import 'package:pdfx/pdfx.dart';

import 'registration_steps_view_controller.dart';

class RegistrationStepsViewModel extends RegistrationStepsProtocol {
  //TODO Marcio : Implement get url for myMelf
  final PdfController _pdfController = PdfController(
      document: PdfDocument.openData(InternetFile.get(
          'https://github.com/ScerIO/packages.flutter/raw/fd0c92ac83ee355255acb306251b1adfeb2f2fd6/packages/native_pdf_renderer/example/assets/sample.pdf')));

  @override
  PdfController get pdfController {
    return _pdfController;
  }
}
