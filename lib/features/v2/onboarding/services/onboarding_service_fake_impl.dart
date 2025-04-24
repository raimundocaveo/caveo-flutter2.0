import 'package:result_dart/result_dart.dart';

import '../data/models/get_opening_step_answers_response.dart';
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

  @override
  AsyncResult<GetOpeningStepAnswersResponse> getOpeningStepAnswers() async {
    const response = GetOpeningStepAnswersResponse.success(
      personalInformation: PersonalInformation(
        name: 'Mariana da Silva',
      ),
      enterpriseInformation: EnterpriseInformation(
        openingAddressState: 'São Paulo, SP',
      ),
    );

    return const Success(response);
  }
}
