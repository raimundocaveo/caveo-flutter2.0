import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../data/repositories/onboarding_repository.dart';
import '../domain/models/company_registration_model.dart';
import '../domain/models/company_registration_notifier.dart';
import '../edit_opening_address/providers/edit_opening_address_provider.dart';
import '../view_models/review_company_data_viewmodel.dart';

class ReviewCompanyDataProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<CompanyRegistrationModel>(
        create: (context) => const CompanyRegistrationModel(
          openingAddressState: '',
          enterpriseLegalName: '',
          enterpriseAddressType: EnterpriseAddressType.virtualCaveo,
          hasOtherPartners: false,
          hasConfirmedTerms: false,
          openingCities: [],
        ),
      ),
      ChangeNotifierProvider<CompanyRegistrationNotifier>(
        create: (context) => CompanyRegistrationNotifier(
          context.read<CompanyRegistrationModel>(),
        ),
      ),
      ChangeNotifierProvider<ReviewCompanyDataViewModel>(
        create: (context) => ReviewCompanyDataViewModel(
          onboardingRepository: context.read<OnboardingRepository>(),
          companyRegistrationNotifier:
              context.read<CompanyRegistrationNotifier>(),
        ),
      ),
      ...EditOpeningAddressProviders().execute(),
    ];
  }
}
