import '../../../api/routes/profile_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class ProfileUpdateDataUserUseCaseProtocol {
  void execute({required String crm, required String phone, Success? success, Failure? failure});
}

class ProfileUpdateDataUserUseCase extends ProfileUpdateDataUserUseCaseProtocol {
  final ProfileRoutesProtocol routes;

  ProfileUpdateDataUserUseCase({required this.routes});

  @override
  void execute({required String crm, required String phone, Success? success, Failure? failure}) {
    routes.updateDataUser(
      crm: crm,
      phone: phone,
      success: (_) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
