import '../../../api/routes/client_routes.dart';
import '../../../models/server_error.dart';
import '../../../shared/models/cliente_model.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(String allClients);

abstract class UpdateClientUseCaseProtocol {
  void execute({Cliente? client, String? id, Success? success, Failure? failure});
}

class UpdateClientUseCase extends UpdateClientUseCaseProtocol {
  final ClientRoutesProtocol routes;

  UpdateClientUseCase({required this.routes});

  @override
  void execute({String? id, Cliente? client, Success? success, Failure? failure}) {
    routes.updateClient(
      request: client,
      id: id,
      success: (result) {
        final clients = result.toString();

        success?.call(clients);
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
