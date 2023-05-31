import '../../../api/routes/services_routes.dart';
import '../../../models/server_error.dart';
import '../../../shared/models/servico_model.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(List<Servico> services);

abstract class GetServicesUseCaseProtocol {
  void execute({required String clientId, Success? success, Failure? failure});
}

class GetServicesUseCase extends GetServicesUseCaseProtocol {
  final ServicesRoutesProtocol routes;

  GetServicesUseCase({required this.routes});

  @override
  void execute({required String clientId, Success? success, Failure? failure}) {
    routes.getServicesByStatus(
      clientId: clientId,
      success: (result) {
        try {
          success?.call(List<Servico>.from(result.map((invoice) => Servico.fromJson(invoice))));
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
