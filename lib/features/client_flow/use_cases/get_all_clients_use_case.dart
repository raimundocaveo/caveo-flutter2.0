import '../../../api/routes/client_routes.dart';
import '../../../models/server_error.dart';
import '../models/all_clients.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(AllClients allClients);

abstract class GetAllClientsUseCaseProtocol {
  void execute({Success success, Failure failure});
}

class GetAllClientsUseCase extends GetAllClientsUseCaseProtocol {
  final ClientRoutesProtocol routes;

  GetAllClientsUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getAllClients(
      success: (result) {
        try {
          final clients = AllClients.fromMap(result);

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
