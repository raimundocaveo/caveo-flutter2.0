import '../../../api/routes/services_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class GetServiceTypeUseCaseProtocol {
  void execute({required int type, Success? success, Failure? failure});
}

class GetServiceTypeUseCase extends GetServiceTypeUseCaseProtocol {
  final ServicesRoutes routes;

  GetServiceTypeUseCase({required this.routes});

  @override
  void execute({required int type, Success? success, Failure? failure}) {
    routes.getServiceType(
      type: type,
    );
  }
}
