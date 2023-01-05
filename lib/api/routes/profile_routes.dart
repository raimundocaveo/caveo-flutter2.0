import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class ProfileRoutesProtocol {
  void getProfile({Success? success, Failure? failure});
  void saveInfoAccountCRM({required String crm, Success? success, Failure? failure});
  void saveInfoAccountPhone({required String phone, Success? success, Failure? failure});
}

class ProfileRoutes extends ProfileRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getProfile({Success? success, Failure? failure}) {
    final endpoint = Endpoint(path: '/auth/myself', method: Method.get);

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void saveInfoAccountCRM({required String crm, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      path: '/auth/update',
      method: Method.put,
      data: {'crm': crm},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void saveInfoAccountPhone({required String phone, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      path: '/auth/update',
      method: Method.put,
      data: {'phone': phone},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
