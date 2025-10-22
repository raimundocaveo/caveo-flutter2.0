import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../../../shared/localization/localization_service.dart';
import '../../../../face_recognition/providers/face_recognition_providers.dart';
import '../../data/repositories/onboarding_repository.dart';
import '../../data/repositories/onboarding_repository_impl.dart';
import '../../services/onboarding_service.dart';
import '../domain/models/legal_person.dart';
import '../legal_resume/providers/legal_resume_provider.dart';

class LegalPersonProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<OnboardingRepository>(
        create: (context) => OnboardingRepositoryImpl(
          onboardingService: context.read<OnboardingService>(),
          localizationService: context.read<LocalizationService>(),
        ),
      ),
      Provider<LegalPerson>(
        create: (_) => LegalPerson(
          enterprisePropertyType: EnterprisePropertyType.commercial,
          enterpriseOpeningAddress: EnterpriseAddress(
            addressType: EnterprisePropertyType.virtualOffice,
            isResidentialAvailable: false,
            street: '',
            number: '',
            neighborhood: '',
            city: '',
            state: '',
            zipCode: '',
            complement: '',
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
      ...FaceRecognitionProviders().execute(),
    ];
  }
}
