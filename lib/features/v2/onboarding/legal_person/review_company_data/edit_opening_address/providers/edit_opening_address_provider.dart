import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../../data/repositories/onboarding_repository.dart';
import '../../../domain/models/legal_person.dart';
import '../domain/models/edit_opening_address.dart';
import '../view_models/edit_opening_address_viewmodel.dart';

class EditOpeningAddressProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<EditOpeningAddress>(
        create: (context) => const EditOpeningAddress(
          cities: [],
        ),
      ),
      ChangeNotifierProvider<EditOpeningAddressViewModel>(
        create: (context) => EditOpeningAddressViewModel(
          onboardingRepository: context.read<OnboardingRepository>(),
          legalPerson: context.read<LegalPerson>(),
          editOpeningAddress: context.read<EditOpeningAddress>(),
        ),
      ),
    ];
  }
}
