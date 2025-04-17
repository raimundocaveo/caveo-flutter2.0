import '../models/get_opening_steps_response.dart';

abstract interface class OnboardingRepository {
  Future<GetOpeningStepsResponse> getCurrentOpeningStep();
}
