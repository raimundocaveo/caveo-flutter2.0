import 'package:result_dart/result_dart.dart';

import '../data/models/get_opening_steps_response.dart';
import '../data/models/onboarding_enums.dart';
import 'onboarding_service.dart';

class OnboardingServiceFakeImpl implements OnboardingService {
  @override
  AsyncResult<GetOpeningStepsResponse> getCurrentOpeningStep() async {
    return const Success(GetOpeningStepsResponse.success(
      step: OpeningStep.companyDocumentsCollecting,
      currentQuestion: OpeningQuestion.enterpriseInfo,
    ));
  }
}
