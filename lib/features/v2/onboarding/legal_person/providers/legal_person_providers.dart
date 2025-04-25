import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../data/repositories/onboarding_repository.dart';
import '../../data/repositories/onboarding_repository_impl.dart';
import '../../services/onboarding_service.dart';
import '../../services/onboarding_service_fake_impl.dart';
import '../review_company_data/data/models/review_company_model.dart';
import '../review_company_data/edit_opening_address/providers/edit_opening_address_provider.dart';
import '../review_company_data/view_models/review_company_data_viewmodel.dart';

class LegalPersonProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<ReviewCompanyModel>(
        create: (_) => const ReviewCompanyModel(
          openingAddressState: '',
          enterpriseLegalName: '',
          enterpriseAddressType: EnterpriseAddressType.virtualCaveo,
          hasOtherPartners: false,
          hasConfirmedTerms: false,
        ),
      ),
      Provider<OnboardingService>(
        create: (context) => OnboardingServiceFakeImpl(),
      ),
      Provider<OnboardingRepository>(
        create: (context) => OnboardingRepositoryImpl(
          onboardingService: context.read<OnboardingService>(),
        ),
      ),
      ChangeNotifierProvider<ReviewCompanyDataViewModel>(
        create: (context) => ReviewCompanyDataViewModel(
          onboardingRepository: context.read<OnboardingRepository>(),
          reviewCompanyModel: context.read<ReviewCompanyModel>(),
        ),
      ),
      ...EditOpeningAddressProviders().execute(),
    ];
  }
}
