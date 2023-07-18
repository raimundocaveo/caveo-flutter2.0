import '../../../api/routes/client_routes.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(String allClients);

abstract class DeleteClientUseCaseProtocol {
  void execute({required int id, Success? success, Failure? failure});
}

class DeleteClientUseCase extends DeleteClientUseCaseProtocol {
  final ClientRoutesProtocol routes;

  DeleteClientUseCase({required this.routes});

  @override
  void execute({required int id, Success? success, Failure? failure}) {
    routes.deleteClient(
      id: id,
      success: (result) {
        final clients = result;

        success?.call(clients.toString());
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
