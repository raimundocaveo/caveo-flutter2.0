import '../../../api/routes/documents_routes.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(dynamic file);

abstract class DownloadFileUseCaseProtocol {
  void execute({required String url, Success? success, Failure? failure});
}

class DownloadFileUseCase extends DownloadFileUseCaseProtocol {
  final DocumentsRoutesProtocol routes;

  DownloadFileUseCase({required this.routes});

  @override
  void execute({required String url, Success? success, Failure? failure}) {
    routes.getFile(
      url: url,
      success: (result) {
        success?.call(result);
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
