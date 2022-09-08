import 'package:pdfx/pdfx.dart';

import 'registration_steps_view_controller.dart';

class RegistrationStepsViewModel extends RegistrationStepsProtocol {
  final PdfController pdfController;

  RegistrationStepsViewModel({this.pdfController});

  @override
  PdfController get controller {
    return pdfController;
  }
}
