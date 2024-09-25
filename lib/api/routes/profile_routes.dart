import '../../features/nps/model/nps_request.dart';
import '../../features/scheduling/models/scheduling_request.dart';
import '../../features/session/models/sign_in_request.dart';
import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class ProfileRoutesProtocol {
  void getProfile({Success? success, Failure? failure});
  void signIn({required SignInRequest signInRequest, Success? success, Failure? failure});
  void updateDataUser({required String crm, required String phone, Success? success, Failure? failure});
  void signDocument({required String type, required bool hasUse, Success? success, Failure? failure});
  void scheduling({required SchedulingRequest schedulingRequest, Success? success, Failure? failure});
  void getWhatsAppUrl({Success? success, Failure? failure});
  void sendAgreement({required String date, Success? success, Failure? failure});
  void sendNps({required NpsRequest npsRequest, Success? success, Failure? failure});
  void getOverdueStatements({Success? success, Failure? failure});
}

class ProfileRoutes extends ProfileRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getProfile({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/auth/myself',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void updateDataUser({required String crm, required String phone, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/auth/update',
      method: Method.put,
      data: {'crm': crm, 'phone': phone},
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void signIn({required SignInRequest signInRequest, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/auth/login',
      method: Method.post,
      data: signInRequest.toMap(),
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void signDocument({required String type, required bool hasUse, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/auth/sign-document',
      method: Method.post,
      data: {
        'type': type,
        'unsignVirtualOfficeContract': hasUse,
      },
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void scheduling({required SchedulingRequest schedulingRequest, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/auth/schedule-digital-certificate-emission',
      method: Method.post,
      data: schedulingRequest.toMap(),
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getWhatsAppUrl({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/app-informacoes',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void sendAgreement({required String date, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/auth/visualizou-informativo-vinculo-pj',
      method: Method.post,
      data: {
        'date': date,
      },
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void sendNps({required NpsRequest npsRequest, Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/auth/nps',
      method: Method.post,
      data: npsRequest.toMap(),
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }

  @override
  void getOverdueStatements({Success? success, Failure? failure}) {
    final endpoint = Endpoint(
      version: 'v3',
      path: '/auth/overdue-statements',
      method: Method.get,
    );

    _provider.request(endpoint: endpoint, success: success, failure: failure);
  }
}
