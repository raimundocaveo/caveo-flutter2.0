import 'package:flutter/material.dart';

import '../../api/routes/registration_routes.dart';
import '../../api/routes/signature_routes.dart';
import 'registration_steps/registration_steps_view_controller.dart';
import 'registration_steps/registration_steps_view_model.dart';
import 'signature/signature_view_controller.dart';
import 'signature/signature_view_model.dart';
import 'use_cases/get_link_signature_use_case.dart';
import 'use_cases/get_step_use_case.dart';

class MenuFactory {
  static StatefulWidget registrationSteps() {
    final routes = RegistrationRoutes();
    final getStepUseCase = GetStepUseCase(routes: routes);
    final viewModel = RegistrationStepsViewModel(getStepUseCase: getStepUseCase);

    return RegistrationStepsViewController(viewModel: viewModel);
  }

  static StatefulWidget signature() {
    final routes = SignatureRoutes();
    final getLinkSignatureUseCase = GetLinkSignatureUseCase(routes: routes);
    final viewModel = SignatureViewModel(getLinkSignatureUseCase: getLinkSignatureUseCase);

    return SignatureViewController(viewModel: viewModel);
  }
}
