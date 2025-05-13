import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../../../../shared/services/address/address-service.dart';
import '../../../../../../shared/services/virtual-office-contract/virtual-office-contract-service.dart';
import '../../../data/repositories/onboarding_repository.dart';
import '../../../view_models/onboarding_viewmodel.dart';
import '../../domain/models/legal_person.dart';
import '../view_models/legal_resume_viewmodel.dart';

class LegalResumeProviders {
  List<SingleChildWidget> execute() {
    return [
      ChangeNotifierProvider<LegalResumeViewModel>(
        create: (context) => LegalResumeViewModel(
          onboardingRepository: context.read<OnboardingRepository>(),
          legalPerson: context.read<LegalPerson>(),
          onboardingViewModel: context.read<OnboardingViewModel>(),
          virtualOfficeContractService:
              context.read<VirtualOfficeContractService>(),
          addressService: context.read<AddressService>(),
        ),
      ),
    ];
  }
}
