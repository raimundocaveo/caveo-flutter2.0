import '../../../api/routes/profile_routes.dart';
import '../../../models/server_error.dart';
import '../model/nps_request.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function();

abstract class SendNpsUseCaseProtocol {
  void execute({required NpsRequest npsRequest, Success? success, Failure? failure});
}

class SendNpsUseCase extends SendNpsUseCaseProtocol {
  final ProfileRoutesProtocol routes;

  SendNpsUseCase({required this.routes});

  @override
  void execute({required NpsRequest npsRequest, Success? success, Failure? failure}) {
    routes.sendNps(
      npsRequest: npsRequest,
      success: (_) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
