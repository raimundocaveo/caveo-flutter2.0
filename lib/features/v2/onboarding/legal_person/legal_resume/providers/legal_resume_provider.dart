import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../../../../shared/services/address/address-service.dart';
import '../../../../../../shared/services/v2/async_http_client.dart';
import '../../../../../../shared/services/virtual-office-contract/virtual-office-contract-service.dart';
import '../../../../../auth/services/auth_storage.dart';
import '../../../../../geolocation/data/services/geolocator_service_impl.dart';
import '../../../../../terms/repositories/terms_repository.dart';
import '../../../../../terms/repositories/terms_repository_impl.dart';
import '../../../../../terms/services/terms_service.dart';
import '../../../../../terms/services/terms_service_impl.dart';
import '../../../data/repositories/onboarding_repository.dart';
import '../../../view_models/onboarding_viewmodel.dart';
import '../../domain/models/legal_person.dart';
import '../view_models/legal_resume_viewmodel.dart';

class LegalResumeProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<AsyncHttpClientPainelAdmin>(
        create: (context) => AsyncHttpClientPainelAdmin(
          authStorage: context.read<AuthStorage>(),
        ),
      ),
      Provider<TermsService>(
        create: (context) => TermsServiceImpl(
          httpClient: context.read<AsyncHttpClientPainelAdmin>(),
        ),
      ),
      Provider<TermsRepository>(
        create: (context) => TermsRepositoryImpl(
          getGeolocationRepository: GeolocatorServiceImpl(
            httpClient: context.read<AsyncHttpClientPainelAdmin>(),
          ),
          termsService: context.read<TermsService>(),
        ),
      ),
      ChangeNotifierProvider<LegalResumeViewModel>(
        create: (context) => LegalResumeViewModel(
          onboardingRepository: context.read<OnboardingRepository>(),
          legalPerson: context.read<LegalPerson>(),
          onboardingViewModel: context.read<OnboardingViewModel>(),
          virtualOfficeContractService:
              context.read<VirtualOfficeContractService>(),
          addressService: context.read<AddressService>(),
          termsRepository: context.read<TermsRepository>(),
        ),
      ),
    ];
  }
}
