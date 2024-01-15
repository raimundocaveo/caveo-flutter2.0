import '../../../api/routes/profile_routes.dart';
import '../models/scheduling_request.dart';

typedef Failure = void Function(String error);
typedef Success = void Function();

abstract class SaveSchedulingUseCaseProtocol {
  void execute({required SchedulingRequest schedulingRequest, Success success, Failure failure});
}

class SaveSchedulingUseCase extends SaveSchedulingUseCaseProtocol {
  ProfileRoutesProtocol routes;

  SaveSchedulingUseCase({required this.routes});

  @override
  void execute({required SchedulingRequest schedulingRequest, Success? success, Failure? failure}) {
    routes.scheduling(
      schedulingRequest: schedulingRequest,
      success: (_) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.message ?? '');
      },
    );
  }
}
