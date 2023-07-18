import '../../../api/routes/signature_routes.dart';
import '../../../models/server_error.dart';
import '../signature/models/signature.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(Signature link);

abstract class GetLinkSignatureUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetLinkSignatureUseCase extends GetLinkSignatureUseCaseProtocol {
  final SignatureRoutesProtocol routes;

  GetLinkSignatureUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getStripeLink(
      success: (result) {
        try {
          final step = Signature.fromMap(result);

          success?.call(step);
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
