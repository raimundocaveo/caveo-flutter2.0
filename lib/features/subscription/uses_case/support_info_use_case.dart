import '../../../api/routes/subscription_verify.dart';
import '../../../models/server_error.dart';
import '../../../models/support_info.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(SupportInfo info);

abstract class SupportInfoUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class SupportInfoUseCase extends SupportInfoUseCaseProtocol {
  SubscriptionVerifyRoutesProtocol routes;

  SupportInfoUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getInformation(
      success: (result) {
        try {
          final information = SupportInfo.fromMap(result);
          success?.call(information);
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
