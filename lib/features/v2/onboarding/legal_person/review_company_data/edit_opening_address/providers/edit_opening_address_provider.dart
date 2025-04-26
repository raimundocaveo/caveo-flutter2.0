import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../../data/repositories/onboarding_repository.dart';
import '../../../../data/repositories/onboarding_repository_impl.dart';
import '../../../../services/onboarding_service_fake_impl.dart';
import '../../domain/models/company_registration_notifier.dart';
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
      ChangeNotifierProvider<EditOpeningAddressViewModel>(
        create: (context) => EditOpeningAddressViewModel(
          onboardingRepository: context.read<OnboardingRepository>(),
          companyRegistrationNotifier:
              context.read<CompanyRegistrationNotifier>(),
        ),
      ),
    ];
  }
}
