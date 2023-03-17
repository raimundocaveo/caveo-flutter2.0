import '../setup/api_provider.dart';

abstract class DocumentsRoutesProtocol {
  void getFile({required String url, Success? success, Failure? failure});
}

class DocumentsRoutes extends DocumentsRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getFile({required String url, Success? success, Failure? failure}) {
    _provider.get(
      url: url,
      success: success,
      failure: failure,
    );
  }
}
