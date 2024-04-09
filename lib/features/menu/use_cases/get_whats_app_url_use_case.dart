import '../../../api/routes/profile_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function(String redirectUrl);
typedef Failure = void Function(ServerError error);

abstract class GetWhatsAppUrlUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetWhatsAppUrlUseCase extends GetWhatsAppUrlUseCaseProtocol {
  final ProfileRoutesProtocol routes;

  GetWhatsAppUrlUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getWhatsAppUrl(
      success: (result) {
        try {
          final whatsAppUrl = result['informacoes']['numero_whatsapp'] as String;

          success?.call(whatsAppUrl);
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
