import '../../../api/routes/taxes_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function(String message);
typedef Failure = void Function(ServerError error);

abstract class PayTaxesUseCaseProtocol {
  void execute({required String id, Success success, Failure failure});
}

class PayTaxesUseCase extends PayTaxesUseCaseProtocol {
  final TaxesRoutesProtocol routes;

  PayTaxesUseCase({required this.routes});

  @override
  void execute({required String id, Success? success, Failure? failure}) {
    routes.payAllTaxes(
      id: id,
      success: (result) {
        success?.call(result.response.data['message']);
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
