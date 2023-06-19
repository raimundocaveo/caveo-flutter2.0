import '../../../api/routes/services_routes.dart';
import '../../../models/server_error.dart';
import '../../../shared/models/servico_model.dart';

typedef Success = void Function(List<Servico> services);
typedef Failure = void Function(ServerError error);

abstract class GetRecentServiceUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetRecentServiceUseCase extends GetRecentServiceUseCaseProtocol {
  final ServicesRoutes routes;

  GetRecentServiceUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getRecentService(
      success: (result) {
        try {
          final List<dynamic> rawServiceList = result['services'];
          final invoiceList = Servico.fromMaps(rawServiceList);
          success?.call(invoiceList);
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
