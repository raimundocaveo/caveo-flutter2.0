import 'package:result_dart/result_dart.dart';

import '../../services/onboarding_service.dart';
import '../models/get_opening_steps_response.dart';
import 'onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingService _onboardingService;

  OnboardingRepositoryImpl({
    required OnboardingService onboardingService,
  }) : _onboardingService = onboardingService;

  @override
  AsyncResult<GetOpeningStepsResponse> getCurrentOpeningStep() async {
    final response = await _onboardingService.getCurrentOpeningStep();

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar etapa'));
    }

    final data = response.getOrNull();

    if (data == null) {
      return Failure(Exception('Erro ao buscar etapa'));
    }

    return Success(data);
  }
}
