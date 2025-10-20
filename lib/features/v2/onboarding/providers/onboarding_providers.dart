import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../../shared/localization/localization_service.dart';

import '../../../../shared/localization/localization_service_impl.dart';
import '../../../../shared/services/v2/async_http_client.dart';
import '../../../auth/services/auth_storage.dart';
import '../../../geolocation/data/services/geolocator_service_impl.dart';
import '../../../terms/repositories/terms_repository.dart';
import '../../../terms/repositories/terms_repository_impl.dart';
import '../../../terms/services/terms_service.dart';
import '../../../terms/services/terms_service_impl.dart';
import '../data/models/onboarding_enums.dart';
import '../data/models/onboarding_model.dart';
import '../data/repositories/onboarding_repository.dart';
import '../data/repositories/onboarding_repository_impl.dart';
import '../legal_person/providers/legal_person_providers.dart';
import '../natural_person/providers/natural_person_providers.dart';
import '../services/onboarding_service.dart';
import '../services/onboarding_service_impl.dart';
import '../view_models/help_button_viewmodel.dart';
import '../view_models/onboarding_viewmodel.dart';

class OnboardingProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<HelpButtonViewModel>(
        create: (context) => HelpButtonViewModel(),
      ),
      Provider<AsyncHttpClient>(
        create: (context) =>
            AsyncHttpClient(authStorage: context.read<AuthStorage>()),
      ),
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
      Provider<LocalizationService>(
        create: (context) => LocalizationServiceImpl(
          httpClient: AsyncHttpClient(
              type: HttpClientType.painelAdmin,
              authStorage: context.read<AuthStorage>()),
        ),
      ),
      Provider<OnboardingService>(
        create: (context) => OnboardingServiceImpl(
          httpClient: AsyncHttpClient(
              type: HttpClientType.painelAdmin,
              authStorage: context.read<AuthStorage>()),
        ),
      ),
      Provider<OnboardingRepository>(
        create: (context) => OnboardingRepositoryImpl(
          onboardingService: context.read<OnboardingService>(),
          localizationService: context.read<LocalizationService>(),
        ),
      ),
      Provider<OnboardingModel>(
        create: (context) => const OnboardingModel(
          currentStep: null,
          currentAnswer: OpeningQuestion.personalIdentification,
          bankingTerm: null,
        ),
      ),
      ChangeNotifierProvider<OnboardingViewModel>(
        create: (context) => OnboardingViewModel(
          onboardingRepository: context.read<OnboardingRepository>(),
          onboardingModel: context.read<OnboardingModel>(),
          authStorage: context.read<AuthStorage>(),
          termsRepository: context.read<TermsRepository>(),
        ),
      ),
      ...NaturalPersonProviders().execute(),
      ...LegalPersonProviders().execute(),
    ];
  }
}
