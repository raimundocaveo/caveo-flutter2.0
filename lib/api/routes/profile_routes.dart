import '../../features/session/models/sign_in_request.dart';
import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class ProfileRoutesProtocol {
  void getProfile({Success? success, Failure? failure});
  void signIn({required SignInRequest signInRequest, Success? success, Failure? failure});
  void updateDataUser({required String crm, required String phone, Success? success, Failure? failure});
}

class ProfileRoutes extends ProfileRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getProfile({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v2',
      path: '/auth/myself',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void updateDataUser({required String crm, required String phone, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v2',
      path: '/auth/update',
      method: Method.put,
      data: {'crm': crm, 'phone': phone},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void signIn({required SignInRequest signInRequest, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v2',
      path: '/auth/temp-login',
      method: Method.post,
      data: signInRequest.toMap(),
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
