import '../../../api/routes/taxes_routes.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(String test);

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
      success: (result) {
        try {
          const monthTaxes = 'test-Use-Case';

          success?.call(monthTaxes);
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
