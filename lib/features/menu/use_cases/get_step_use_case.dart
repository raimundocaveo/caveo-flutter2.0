import '../../../api/routes/registration_routes.dart';
import '../../../models/server_error.dart';
import '../registration_steps/models/step_registration.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(RegistrationResult registrationResult);

abstract class GetStepUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetStepUseCase extends GetStepUseCaseProtocol {
  final RegistrationRoutesProtocol routes;

  GetStepUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getStep(
      success: (result) {
        try {
          final steps = RegistrationResult.fromMap(result);

          success?.call(steps);
        } on Error catch (error) {
          failure?.call(error.asInternalError());
        }
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}

class RegistrationResult {
  final double currentStep;
  final List<StepRegistration>? steps;
  final bool isFromSaoPaulo;

  RegistrationResult.fromMap(Map<String, dynamic> map)
      : currentStep = map['enterpriseOpeningProcess'].toDouble(),
        isFromSaoPaulo = map['isFromSaoPaulo'] ?? false,
        steps = map['stagesOpeningEnterpriseJson'] != null
            ? StepRegistration.fromMapList(map['stagesOpeningEnterpriseJson'])
            : null;
}
