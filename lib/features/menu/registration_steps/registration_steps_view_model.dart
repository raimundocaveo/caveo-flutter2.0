import 'package:pdfx/pdfx.dart';

import 'registration_steps_view_controller.dart';

class RegistrationStepsViewModel extends RegistrationStepsProtocol {
  final PdfController controller;

  RegistrationStepsViewModel({this.controller});

  @override
  PdfController get pdfController {
    return controller;
  }
}
