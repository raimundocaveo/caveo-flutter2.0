import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../data/repositories/onboarding_repository.dart';
import '../../domain/models/legal_person.dart';
import '../edit_opening_address/providers/edit_opening_address_provider.dart';
import '../view_models/review_company_data_viewmodel.dart';

class ReviewCompanyDataProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<LegalPerson>(
        create: (context) => LegalPerson(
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
          hasOtherPartners: false,
        ),
      ),
      ChangeNotifierProvider<ReviewCompanyDataViewModel>(
        create: (context) => ReviewCompanyDataViewModel(
          onboardingRepository: context.read<OnboardingRepository>(),
          legalPerson: context.read<LegalPerson>(),
        ),
      ),
      ...EditOpeningAddressProviders().execute(),
    ];
  }
}
