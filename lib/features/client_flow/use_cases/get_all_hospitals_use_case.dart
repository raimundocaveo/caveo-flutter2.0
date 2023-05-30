import '../../../api/routes/client_routes.dart';
import '../../../models/server_error.dart';
import '../../../shared/models/cliente_model.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(List<Cliente> allClients);

abstract class GetAllHospitalsUseCaseProtocol {
  void execute({Success success, Failure failure});
}

class GetAllHospitalsUseCase extends GetAllHospitalsUseCaseProtocol {
  final ClientRoutesProtocol routes;

  GetAllHospitalsUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getAllHospitals(
      success: (result) {
        try {
          final clients = <Cliente>[];
          clients.addAll(List<Cliente>.from(result?.map((client) => Cliente.fromJson(client))));

          success?.call(clients);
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
