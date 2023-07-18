import '../../../api/routes/force_update_routes.dart';
import '../../../models/minimum_version.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError serverError);
typedef Success = void Function(MinimumVersion minimumVersion);

abstract class GetMinimumVersionUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetMinimumVersionUseCase extends GetMinimumVersionUseCaseProtocol {
  final ForceUpdateRoutesProtocol routes;

  GetMinimumVersionUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getMinimumVersion(
      success: (response) {
        try {
          final minimumVersion = MinimumVersion.fromMap(response);

          success?.call(minimumVersion);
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
