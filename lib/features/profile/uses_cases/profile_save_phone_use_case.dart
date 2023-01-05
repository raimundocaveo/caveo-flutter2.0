import '../../../api/routes/profile_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class ProfileSaveInfoPhoneUseCaseProtocol {
  void execute({required String phone, Success? success, Failure? failure});
}

class ProfileSaveInfoPhoneUseCase extends ProfileSaveInfoPhoneUseCaseProtocol {
  final ProfileRoutesProtocol routes;

  ProfileSaveInfoPhoneUseCase({required this.routes});

  @override
  void execute({required String phone, Success? success, Failure? failure}) {
    routes.saveInfoAccountPhone(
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
