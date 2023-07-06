import '../../../api/routes/services_routes.dart';
import '../../../models/server_error.dart';
import '../../../shared/models/servico_model.dart';

typedef Success = Function(Servico service);
typedef Failure = Function(ServerError error);

abstract class EditServiceUseCaseProtocol {
  void execute({required Servico service, Success? success, Failure? failure});
}

class EditServiceUseCase extends EditServiceUseCaseProtocol {
  final ServicesRoutesProtocol routes;
  EditServiceUseCase({required this.routes});

  @override
  void execute({required Servico service, Success? success, Failure? failure}) {
    routes.editService(
      service: service,
      success: (result) {
        try {
          final service = Servico.fromJson(result);
          success?.call(service);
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
