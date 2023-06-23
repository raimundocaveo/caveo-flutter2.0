import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class ServicesRoutesProtocol {
  void getServicesByDateAndId({
    required String clientId,
    required String date,
    Success? success,
    Failure? failure,
  });
  void getRecentService({Success? success, Failure? failure});
  void getAllServiceSeparatedByMonth({Success? success, Failure? failure});
  void getServiceType({required int type, Success? success, Failure? failure});
}

class ServicesRoutes extends ServicesRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getServicesByDateAndId({
    required String clientId,
    required String date,
    Success? success,
    Failure? failure,
  }) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/servico/por-status?status=PREVISTO&status=NAO_FATURADO',
      queryParameters: {'clientId': clientId, 'date': date},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getRecentService({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/servico/servicos-recentes',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getAllServiceSeparatedByMonth({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/servico/por-mes',
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getServiceType({required int type, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v2',
      path: '/servico/subtipos-servico',
      queryParameters: {'type': type},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
