import '../../../api/routes/onboarding_routes.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(String link);

abstract class SaveFileUseCaseProtocol {
  void execute({required String base64, required String nameFile, Success? success, Failure? failure});
}

class SaveFileUseCase extends SaveFileUseCaseProtocol {
  final OnboardingRoutesProtocol routes;

  SaveFileUseCase({required this.routes});

  @override
  void execute({required String base64, required String nameFile, Success? success, Failure? failure}) {
    routes.saveFile(
      base64: base64,
      nameFile: nameFile,
      success: (result) {
        success?.call(result['link']);
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
