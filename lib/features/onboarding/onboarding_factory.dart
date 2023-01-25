import 'package:flutter/widgets.dart';

import '../../shared/models/myself_model.dart';
import 'onboarding/onboarding_view_controller.dart';
import 'onboarding/onboarding_view_model.dart';

class OnboardingFactory {
  static const String onboardingRoute = '/onboarding';

  static StatefulWidget onboarding({required Myself user}) {
    final viewModel = OnboardingViewModel(user: user);

    return OnboardingViewController(viewModel: viewModel);
  }
}
