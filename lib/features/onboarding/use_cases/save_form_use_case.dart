import '../../../api/routes/onboarding_routes.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function();

abstract class SaveFormUseCaseProtocol {
  void execute({required String form, required String idempotencyKey, Success? success, Failure? failure});
}

class SaveFormUseCase extends SaveFormUseCaseProtocol {
  final OnboardingRoutesProtocol routes;

  SaveFormUseCase({required this.routes});

  @override
  void execute({required String form, required String idempotencyKey, Success? success, Failure? failure}) {
    routes.saveForm(
      form: form,
      idempotencyKey: idempotencyKey,
      success: (result) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
