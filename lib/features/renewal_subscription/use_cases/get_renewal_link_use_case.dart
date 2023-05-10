import '../../../api/routes/signature_routes.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(String renewalLink);

abstract class GetRenewalLinkUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetRenewalLinkUseCase extends GetRenewalLinkUseCaseProtocol {
  final SignatureRoutes routes;

  GetRenewalLinkUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getRenewalLink(
      success: (result) {
        success?.call(result['url']);
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
