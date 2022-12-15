import '../../../api/routes/taxes_routes.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(String test);

abstract class PayWithLetsbankUseCaseProtocol {
  void execute({required String id, Success success, Failure failure});
}

class PayWithLetsbankUseCase extends PayWithLetsbankUseCaseProtocol {
  final TaxesRoutesProtocol routes;

  PayWithLetsbankUseCase({required this.routes});

  @override
  void execute({required String id, Success? success, Failure? failure}) {
    routes.putLetsBank(
      id: id,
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
