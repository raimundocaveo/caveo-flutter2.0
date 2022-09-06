import 'package:flutter/material.dart';
import 'package:internet_file/internet_file.dart';
import 'package:pdfx/pdfx.dart';

import 'registration_steps/registration_steps_view_controller.dart';
import 'registration_steps/registration_steps_view_model.dart';

class MenuFactory {
  static StatefulWidget registrationSteps({String url}) {
    final controller = PdfController(
      document: PdfDocument.openData(
        InternetFile.get(url),
      ),
    );
    final viewModel = RegistrationStepsViewModel(controller: controller);

    return RegistrationStepsViewController(viewModel: viewModel);
  }
}
