import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class WalletRoutesProtocol {
  void getDocuments({required String enterpriseId, Success? success, Failure? failure});
  void getLinkTemporary({required int id, Success? success, Failure? failure});
}

class WalletRoutes extends WalletRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getDocuments({required String enterpriseId, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      path: '/carteira-de-documentos',
      queryParameters: {'enterpriseId': enterpriseId},
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getLinkTemporary({required int id, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      path: '/carteira-de-documentos/gerar-link-publico/$id',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
