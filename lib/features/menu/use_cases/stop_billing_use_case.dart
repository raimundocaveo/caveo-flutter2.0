import '../../../../api/routes/enterprise_routes.dart';
import '../../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class StopBillingUseCaseProtocol {
  void execute({required String id, Success? success, Failure? failure});
}

class StopBillingUserUseCase extends StopBillingUseCaseProtocol {
  final EnterpriseRoutes routes;

  StopBillingUserUseCase({required this.routes});

  @override
  void execute({required String id, Success? success, Failure? failure}) {
    routes.stopBilling(
      id: id,
      success: (_) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
