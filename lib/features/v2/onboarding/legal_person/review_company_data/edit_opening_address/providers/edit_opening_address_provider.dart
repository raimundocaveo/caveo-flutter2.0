import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../../data/repositories/onboarding_repository.dart';
import '../../../../data/repositories/onboarding_repository_impl.dart';
import '../../../../services/onboarding_service_fake_impl.dart';
import '../data/models/edit_opening_address_model.dart';
import '../view_models/edit_opening_address_viewmodel.dart';

class EditOpeningAddressProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<OnboardingServiceFakeImpl>(
        create: (_) => OnboardingServiceFakeImpl(),
      ),
      Provider<OnboardingRepository>(
        create: (_) => OnboardingRepositoryImpl(
          onboardingService: OnboardingServiceFakeImpl(),
        ),
      ),
      Provider<EditOpeningAddressModel>(
        create: (_) => const EditOpeningAddressModel(
          openingAddressState: '',
          openingCities: [],
        ),
      ),
      ChangeNotifierProvider<EditOpeningAddressViewModel>(
        create: (_) => EditOpeningAddressViewModel(
          editOpeningAddressModel: const EditOpeningAddressModel(
            openingAddressState: '',
            openingCities: [],
          ),
          onboardingRepository: OnboardingRepositoryImpl(
            onboardingService: OnboardingServiceFakeImpl(),
          ),
        ),
      ),
    ];
  }
}
