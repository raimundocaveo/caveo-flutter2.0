import '../../../api/routes/taxes_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class SendSmsCodeUseCaseProtocol {
  void execute({required String id, required String code, Success success, Failure failure});
}

class SendSmsCodeUseCase extends SendSmsCodeUseCaseProtocol {
  final TaxesRoutesProtocol routes;

  SendSmsCodeUseCase({required this.routes});

  @override
  void execute({required String id, required String code, Success? success, Failure? failure}) {
    routes.codeVerification(
      id: id,
      code: code,
      success: (_) {
        try {
          success?.call();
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
