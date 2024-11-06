import '../../../api/routes/client_routes.dart';
import '../../../models/client.dart';
import '../../../models/invoice.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(String allClients);

abstract class UpdateClientUseCaseProtocol {
  void execute({Client? client, int? id, Success? success, Failure? failure});
  void executeUpdateInvoice({Invoice? invoice, Success? success, Failure? failure});
}

class UpdateClientUseCase extends UpdateClientUseCaseProtocol {
  final ClientRoutesProtocol routes;

  UpdateClientUseCase({required this.routes});

  @override
  void execute({int? id, Client? client, Success? success, Failure? failure}) {
    routes.updateClient(
      client: client,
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

  @override
  void executeUpdateInvoice({Invoice? invoice, Success? success, Failure? failure}) {
    routes.updateFocus(
      invoice: invoice,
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
