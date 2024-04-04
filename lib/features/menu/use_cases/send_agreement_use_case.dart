import '../../../api/routes/profile_routes.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function();

abstract class SendAgreementUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class SendAgreementUseCase extends SendAgreementUseCaseProtocol {
  final ProfileRoutesProtocol routes;

  SendAgreementUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    // routes.sendAgreement(
    //   success: (_) {
    //     success?.call();
    //   },
    //   failure: (error) {
    //     failure?.call(error.asServerError());
    //   },
    // );
  }
}
