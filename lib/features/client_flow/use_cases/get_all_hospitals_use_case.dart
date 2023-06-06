import '../../../api/routes/client_routes.dart';
import '../../../models/client.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(List<Client> allClients);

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
          final clients = <Client>[];
          clients.addAll(List<Client>.from(result?.map((client) => Client.fromMap(client))));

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
