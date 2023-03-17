import '../../../api/routes/onboarding_routes.dart';
import '../../../models/server_error.dart';
import '../models/onboarding_form.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(OnboardingForm form);

abstract class GetNewFormUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetNewFormUseCase extends GetNewFormUseCaseProtocol {
  final OnboardingRoutesProtocol routes;

  GetNewFormUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getNewForm(
      success: (result) {
        try {
          final form = OnboardingForm.fromMap(result);
          success?.call(form);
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
