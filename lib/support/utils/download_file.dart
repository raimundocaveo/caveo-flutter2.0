import 'dart:io';

import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

import '../../api/routes/documents_routes.dart';
import '../../features/wallet/use_cases/download_file_use_case.dart';

typedef Failure = void Function();
typedef Success = void Function(dynamic file);

abstract class RemoteFileProtocol {
  void download({required String url, Success? success, Failure? failure});
  void openFile({
    required String fileName,
    required dynamic fileContent,
    Success? success,
    Failure? failure,
  });
}

class RemoteFile extends RemoteFileProtocol {
  @override
  void download({required String url, Success? success, Failure? failure}) {
    final DocumentsRoutesProtocol routes = DocumentsRoutes();
    final DownloadFileUseCaseProtocol downloadFileUseCase = DownloadFileUseCase(
      routes: routes,
    );

    downloadFileUseCase.execute(
      url: url,
      success: (data) {
        success?.call(data);
      },
      failure: (error) {
        failure?.call();
      },
    );
  }

  @override
  Future<void> openFile({
    required String fileName,
    required dynamic fileContent,
    Success? success,
    Failure? failure,
  }) async {
    final name = fileName.split('/').last.split('?').first;
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.absolute.path}/$name');

    try {
      final randomAccessfile = file.openSync(mode: FileMode.write);
      randomAccessfile.writeFromSync(fileContent);
      await randomAccessfile.close();
      final result = await OpenFilex.open(file.path);

      // Verificar se o arquivo foi aberto com sucesso
      if (result.type == ResultType.done ||
          result.type == ResultType.noAppToOpen) {
        success?.call(fileContent);
      } else {
        failure?.call();
      }
    } on Exception {
      failure?.call();
    }
  }
}
