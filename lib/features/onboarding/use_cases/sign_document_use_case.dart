import '../../../api/routes/profile_routes.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function();

abstract class SignDocumentUseCaseProtocol {
  void execute({required String label, Success? success, Failure? failure});
}

class SignDocumentUseCase extends SignDocumentUseCaseProtocol {
  final ProfileRoutesProtocol routes;

  SignDocumentUseCase({required this.routes});

  @override
  void execute({required String label, Success? success, Failure? failure}) {
    routes.signDocument(
      label: label,
      success: (result) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
