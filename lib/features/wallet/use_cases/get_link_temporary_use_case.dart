import '../../../api/routes/wallet_routes.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(String link);

abstract class GetLinkTemporaryUseCaseProtocol {
  void execute({required int id, Success? success, Failure? failure});
}

class GetTemporaryLinkUseCase extends GetLinkTemporaryUseCaseProtocol {
  final WalletRoutesProtocol routes;

  GetTemporaryLinkUseCase({required this.routes});

  @override
  void execute({required int id, Success? success, Failure? failure}) {
    routes.getLinkTemporary(
      id: id,
      success: (link) {
        success?.call(link['publicLink']);
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
