import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../api/setup/api_host.dart';
import '../../api/setup/api_provider.dart';
import '../../api/setup/endpoint.dart';
import '../../config/config_provider.dart';
import '../../core/domain/entities/logger_metadata.dart';
import '../../support/utils/constants.dart';
import '../../support/utils/session_manager.dart';
import '../models/myself_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/request.dart';
import 'logger/logger_service.dart';
import 'storage_service.dart';

enum AuthenticationStatus { connected, neverConnected, notAuthorized, unknown }

abstract class AuthServiceProtocol {
  Future<String> whatsAppNumber();
  Future<void> removeCredentials();
  Future<void> saveAcceptedTermsOfUse();
  Future<void> saveAcceptedTermsOfServiceBanking();
  Future<bool> verifyEmail(String email);
  Future<bool> passwordReset(String email);
  Future<Myself> myself({bool force = false});
  Future<dynamic> changePassword(String password);
  Future registerDeviceTokenFirebase(String tokenFirebase);
  Future<void> saveFirebasePushNotificationToken(String token);
  Future<String> photoUploud(String id, String imageBase64);
  Future<void> saveCredentials(String email, String password);
  Future<String> updateAccount(
      {required String phoneNumber, required String crm});
}

class AuthService extends AuthServiceProtocol {
  ApiClient? client;
  final ApiProvider _provider = ApiProvider();
  Myself? _myselfCache;
  final storageService = StorageService(SessionManager.instance.secureStorage);

  AuthService({this.client});

  @override
  Future<dynamic> changePassword(String password) async {
    final token = SessionManager.instance.user?.token;
    final accessToken = 'Bearer $token';
    final request = Request(
      body: {'password': password},
      resource: 'auth/change-password',
      headers: {'Authorization': accessToken},
    );
    final Response response = await client!.post(request);

    return response;
  }

  @override
  Future<String> whatsAppNumber() async {
    final token = SessionManager.instance.user?.token;
    final accessToken = 'Bearer $token';
    final request = Request(
        resource: 'app-informacoes', headers: {'Authorization': accessToken});
    final response = await client!.getSimple(request);

    return response.data['informacoes']['numero_whatsapp'];
  }

  @override
  Future<bool> verifyEmail(String email) async {
    try {
      final request =
          Request(resource: 'auth/verify-email', body: {'email': email});
      final Response response = await client!.post(request);
      return response.statusCode == 200;
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao verificar email',
        error: e,
        metadata: LoggerMetadata(
          resource: 'AuthService',
          additionalData: {'action': 'verify_email'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      return false;
    }
  }

  @override
  Future<Myself> myself({bool force = false}) async {
    if (_myselfCache != null && !force) return _myselfCache!;
    final token = SessionManager.instance.user?.token;
    final accessToken = 'Bearer $token';
    final request = Request(
        resource: 'auth/myself', headers: {'Authorization': accessToken});
    final response = await client!.getSimple(request);

    if (response.statusCode == 200) {
      final myself = Myself.fromJson(response.data);
      _myselfCache = myself;
      return _myselfCache!;
    } else {
      _myselfCache = Myself();
    }

    return Myself();
  }

  @override
  Future<String> photoUploud(String id, String imageBase64) async {
    final token = SessionManager.instance.user?.token;
    final accessToken = 'Bearer $token';

    final request = Request(
      resource: 'auth/upload-avatar',
      headers: {'Authorization': accessToken},
      body: {'avatar': imageBase64},
    );
    final response = await client!.patch(request, id);

    if (response.statusCode == 200) {
      return response.data['avatar'];
    }
    return 'error';
  }

  @override
  Future<String> updateAccount(
      {required String phoneNumber, required String crm}) async {
    final token = SessionManager.instance.user?.token;
    final accessToken = 'Bearer $token';
    final request = Request(
      resource: 'auth/update',
      headers: {'Authorization': accessToken},
      body: {'crm': crm, 'phone': phoneNumber},
    );
    final response = await client!.put(request, '');

    return response.data['message'];
  }

  @override
  Future<bool> passwordReset(String email) async {
    try {
      final request =
          Request(resource: 'auth/password-reset', body: {'email': email});
      final Response response = await client!.post(request);
      return response.statusCode == 200;
    } on Exception catch (e) {
      debugPrint('DioException: $e');
      return false;
    }
  }

  @override
  Future registerDeviceTokenFirebase(String tokenFirebase) async {
    final token = SessionManager.instance.user?.token;
    final accessToken = 'Bearer $token';
    final request = Request(
      resource: 'device',
      body: {'deviceId': tokenFirebase},
      headers: {'Authorization': accessToken},
    );

    return await client!.post(request);
  }

  @override
  Future<void> saveCredentials(String email, String password) async {
    await storageService.setSecureValue(
        key: Constants.emailKeyStorage, value: email);
    await storageService.setSecureValue(
        key: Constants.passwordKeyStorage, value: password);
  }

  @override
  Future<void> removeCredentials() async {
    await storageService.deleteSecureValue(key: Constants.emailKeyStorage);
    await storageService.deleteSecureValue(key: Constants.passwordKeyStorage);
  }

  @override
  Future<void> saveAcceptedTermsOfUse() async {
    final token = SessionManager.instance.user?.token;
    final accessToken = 'Bearer $token';

    final request = Request(
      resource: 'auth/aceitar-termos-de-uso',
      headers: {'Authorization': accessToken},
    );

    await client?.patch(request, '');
  }

  @override
  Future<void> saveAcceptedTermsOfServiceBanking() async {
    var ipAddress = '';

    try {
      final dio = Dio();
      final token = ConfigProvider.instance.ipInfoToken;
      dio.options.headers['Authorization'] = 'Bearer $token';
      final response = await dio.get('https://ipinfo.io/json');
      ipAddress = response.data['ip'];
    } on DioException catch (e, stackTrace) {
      final message = e.response?.data?['message'];
      LoggerService.error(
        'Erro ao obter o IP',
        error: e,
        metadata: LoggerMetadata(
          resource: 'AuthService',
          additionalData: {'action': 'save_accepted_terms_of_service_banking'},
          response: {
            'error_message': message ?? 'Erro ao obter o IP',
            'status_code': e.response?.statusCode,
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
    }

    if (ipAddress.isEmpty) {
      throw PlatformException(
          code: 'IP_ADDRESS_NOT_FOUND', message: 'IP address not found');
    }

    final endpoint = Endpoint(
        path: '${ApiHost.bankingAccountsBaseURL}/accounts/signed-contract',
        method: Method.post,
        external: true,
        data: {'ip_address': ipAddress});

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<void> saveFirebasePushNotificationToken(String token) async {
    final endpoint = Endpoint(
      path:
          '${ApiHost.communicationServiceBaseUrl}/push-notification/subscribe',
      method: Method.post,
      external: true,
      data: {'token': token},
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }
}
