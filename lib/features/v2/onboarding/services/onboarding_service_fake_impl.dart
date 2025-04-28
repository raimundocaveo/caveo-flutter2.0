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
        personalInformationDocuments: PersonalInformationDocuments(
          rg: '98.765.432-1',
          cpf: '987.654.321-00',
        ),
        personalInformationProfessionalStatus:
            PersonalInformationProfessionalStatus(
          isPublicServant: false,
          hasMEI: false,
          isPartner: false,
        ),
        personalInformationComplementaryData:
            PersonalInformationComplementaryData(
          birthOfDate: '29/11/2000',
          maritalStatus: 'Casado(a)',
          montherName: 'Ivaneide',
          address: PersonalInformationAddress(
            city: 'São Paulo',
            state: 'SP',
          ),
        ),
      ),
      enterpriseInformation: EnterpriseInformation(
        openingAddressState: 'São Paulo, SP',
      ),
    );

    return const Success(response);
  }
}
