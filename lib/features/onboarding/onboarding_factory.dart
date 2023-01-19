import 'package:flutter/widgets.dart';

import 'onboarding/onboarding_view_controller.dart';
import 'onboarding/onboarding_view_model.dart';

class OnboardingFactory {
  static const String onboardingRoute = '/onboarding';

  static StatefulWidget onboarding({required String id}) {
    final viewModel = OnboardingViewModel(id: id);

    return OnboardingViewController(viewModel: viewModel);
  }
}
