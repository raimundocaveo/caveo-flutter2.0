import '../../../api/routes/wallet_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class DeleteDocumentUseCaseProtocol {
  void execute({required String documentId, Success? success, Failure? failure});
}

class DeleteDocumentUseCase extends DeleteDocumentUseCaseProtocol {
  final WalletRoutesProtocol routes;

  DeleteDocumentUseCase({required this.routes});

  @override
  void execute({required String documentId, Success? success, Failure? failure}) {
    routes.deleteDocument(
      id: documentId,
      success: (result) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
