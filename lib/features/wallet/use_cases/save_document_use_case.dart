import '../../../api/routes/wallet_routes.dart';
import '../../../models/file_request.dart';
import '../../../models/server_error.dart';
import '../models/wallet_document.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(WalletDocument document, String message);

abstract class SaveDocumentUseCaseProtocol {
  void execute({required FileRequest file, Success? success, Failure? failure});
}

class SaveDocumentUseCase extends SaveDocumentUseCaseProtocol {
  final WalletRoutesProtocol routes;

  SaveDocumentUseCase({required this.routes});

  @override
  void execute({
    required FileRequest file,
    Success? success,
    Failure? failure,
  }) {
    routes.saveDocument(
      file: file,
      success: (result) {
        try {
          final documents = WalletDocument.fromMap(result['data']);

          success?.call(documents, result['message']);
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
