import 'package:flutter/widgets.dart';

import 'onboarding/onboarding_view_controller.dart';
import 'onboarding/onboarding_view_model.dart';

class OnboardingFactory {
  static const String onboardingRoute = '/onboarding';

  static StatefulWidget onboarding() {
    final viewModel = OnboardingViewModel();
    return OnboardingViewController(viewModel: viewModel);
  }
}
