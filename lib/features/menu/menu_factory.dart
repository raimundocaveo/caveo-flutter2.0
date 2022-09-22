import 'package:flutter/material.dart';

import 'registration_steps/registration_steps_view_controller.dart';
import 'registration_steps/registration_steps_view_model.dart';

class MenuFactory {
  static StatefulWidget registrationSteps() {
    final viewModel = RegistrationStepsViewModel();

    return RegistrationStepsViewController(viewModel: viewModel);
  }
}
