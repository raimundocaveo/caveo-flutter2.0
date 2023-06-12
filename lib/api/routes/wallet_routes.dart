import '../../models/file_request.dart';
import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class WalletRoutesProtocol {
  void getDocuments({required String enterpriseId, Success? success, Failure? failure});
  void getLinkTemporary({required String documentId, required String enterpriseId, Success? success, Failure? failure});
  void deleteDocument({required String id, Success? success, Failure? failure});
  void saveDocument({Success? success, Failure? failure, required FileRequest file});
}

class WalletRoutes extends WalletRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getDocuments({required String enterpriseId, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/carteira-de-documentos',
      queryParameters: {'enterpriseId': enterpriseId},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getLinkTemporary(
      {required String documentId, required String enterpriseId, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/carteira-de-documentos/gerar-link-publico/$documentId',
      queryParameters: {'enterpriseId': enterpriseId},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void saveDocument({Success? success, Failure? failure, required FileRequest file}) {
    final endpoint = Endpoint(
      version: 'v2',
      path: '/carteira-de-documentos',
      method: Method.post,
      data: file.toMap(),
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void deleteDocument({required String id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v2',
      path: '/carteira-de-documentos/$id',
      method: Method.delete,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
