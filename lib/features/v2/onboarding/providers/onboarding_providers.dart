import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../../shared/localization/localization_service.dart';
import '../../../../shared/localization/localization_service_fake.dart';
import '../../../../shared/services/v2/async_http_client.dart';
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
        create: (context) => AsyncHttpClient(),
      ),
      Provider<LocalizationService>(
        create: (context) => LocalizationServiceFake(),
      ),
      Provider<OnboardingService>(
        create: (context) => OnboardingServiceImpl(
          httpClient: AsyncHttpClient(type: HttpClientType.painelAdmin),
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
          currentStep: OpeningStep.companyDocumentsCollecting,
          currentAnswer: OpeningQuestion.personalIdentification,
        ),
      ),
      ChangeNotifierProvider<OnboardingViewModel>(
        create: (context) => OnboardingViewModel(
          onboardingRepository: context.read<OnboardingRepository>(),
          onboardingModel: context.read<OnboardingModel>(),
        ),
      ),
      Provider<OnboardingService>(
        create: (context) => OnboardingServiceImpl(
          httpClient: AsyncHttpClient(type: HttpClientType.painelAdmin),
        ),
      ),
      ...NaturalPersonProviders().execute(),
      ...LegalPersonProviders().execute(),
    ];
  }
}
