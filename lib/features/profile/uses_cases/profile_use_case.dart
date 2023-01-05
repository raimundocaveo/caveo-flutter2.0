import '../../../api/routes/profile_routes.dart';
import '../../../models/server_error.dart';
import '../../../shared/models/myself_model.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(Myself myself);

abstract class ProfileUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class ProfileUseCase extends ProfileUseCaseProtocol {
  final ProfileRoutesProtocol routes;

  ProfileUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getProfile(
      success: (result) {
        final myself = Myself.fromJson(result);
        success?.call(myself);
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
