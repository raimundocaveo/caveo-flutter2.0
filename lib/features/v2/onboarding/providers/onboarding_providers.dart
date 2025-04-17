import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repositories/onboarding_repository.dart';
import '../data/repositories/onboarding_repository_impl.dart';
import '../view_models/help_button_viewmodel.dart';
import '../view_models/onboarding_viewmodel.dart';

class OnboardingProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<HelpButtonViewModel>(
        create: (context) => HelpButtonViewModel(),
      ),
      Provider<OnboardingRepository>(
        create: (context) => OnboardingRepositoryImpl(),
      ),
      Provider<OnboardingViewModel>(
        create: (context) => OnboardingViewModel(
          context.read<OnboardingRepository>(),
        ),
      ),
    ];
  }
}
