import 'package:flutter/material.dart';

import 'registration_steps/registration_steps_view_controller.dart';
import 'registration_steps/registration_steps_view_model.dart';

class MenuFactory {
  static StatefulWidget registrationSteps({int stepNumber}) {
    final viewModel = RegistrationStepsViewModel(stepNumber: stepNumber);

    return RegistrationStepsViewController(viewModel: viewModel);
  }
}
