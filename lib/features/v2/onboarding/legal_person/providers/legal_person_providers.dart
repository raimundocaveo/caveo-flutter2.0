import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../data/repositories/onboarding_repository.dart';
import '../../data/repositories/onboarding_repository_impl.dart';
import '../../services/onboarding_service.dart';
import '../../services/onboarding_service_fake_impl.dart';
import '../domain/models/legal_person.dart';
import '../legal_resume/providers/legal_resume_provider.dart';

class LegalPersonProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<OnboardingService>(
        create: (context) => OnboardingServiceFakeImpl(),
      ),
      Provider<OnboardingRepository>(
        create: (context) => OnboardingRepositoryImpl(
          onboardingService: context.read<OnboardingService>(),
        ),
      ),
      Provider<LegalPerson>(
        create: (_) => LegalPerson(
          enterpriseOpeningAddress: EnterpriseAddress(
            street: '',
            number: '',
            neighborhood: '',
            city: '',
            state: '',
            zipCode: '',
          ),
          enterpriseAddressType: EnterpriseAddressType.virtualCaveo,
          enterpriseTradingName: '',
          enterpriseLegalName: '',
          hasOtherPartners: false,
          hasAcceptedVirtualAddressCaveo: false,
          iptuFile: '',
          rentalContractFile: '',
        ),
      ),
      ...LegalResumeProviders().execute(),
    ];
  }
}
