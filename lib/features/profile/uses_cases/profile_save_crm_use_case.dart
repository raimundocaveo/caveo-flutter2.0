import '../../../api/routes/profile_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class ProfileSaveInfoCrmUseCaseProtocol {
  void execute({required String crm, Success? success, Failure? failure});
}

class ProfileSaveInfoCrmUseCase extends ProfileSaveInfoCrmUseCaseProtocol {
  final ProfileRoutesProtocol routes;

  ProfileSaveInfoCrmUseCase({required this.routes});

  @override
  void execute({required String crm, Success? success, Failure? failure}) {
    routes.saveInfoAccountCRM(
      crm: crm,
      success: (_) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
