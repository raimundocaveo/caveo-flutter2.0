import '../models/get_opening_steps_response.dart';
import 'onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  OnboardingRepositoryImpl();

  @override
  Future<GetOpeningStepsResponse> getCurrentOpeningStep() async {
    final response = {
      'step': 'user-documents-collecting',
      'currentQuestion': 'personal-identification',
    };

    return GetOpeningStepsResponse.fromJson(response);
  }
}
