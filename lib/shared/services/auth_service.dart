import 'package:dio/dio.dart';

import '../../support/utils/constants.dart';
import '../../support/utils/session_manager.dart';
import '../models/myself_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/request.dart';
import 'storage_service.dart';

enum AuthenticationStatus { connected, never_connected, not_authorized, unknown }

class AuthService {
  ApiClient? client;
  Myself? _myselfCache;
  final storageService = StorageService();

  AuthService({this.client});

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

  Future<String> whatsAppNumber() async {
    final token = SessionManager.instance.user?.token;
    final accessToken = 'Bearer $token';
    final request = Request(resource: 'app-informacoes', headers: {'Authorization': accessToken});
    final response = await client!.getSimple(request);

    return response.data['informacoes']['numero_whatsapp'];
  }

  Future<bool> verifyEmail(String email) async {
    try {
      final request = Request(resource: 'auth/verify-email', body: {'email': email});
      final Response response = await client!.post(request);
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  Future<Myself> myself({bool force = false}) async {
    if (_myselfCache != null && !force) return _myselfCache!;
    final token = SessionManager.instance.user?.token;
    final accessToken = 'Bearer $token';
    final request = Request(resource: 'auth/myself', headers: {'Authorization': accessToken});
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

  Future<String> updateAccount({required String phoneNumber, required String crm}) async {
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

  Future<bool> passwordReset(String email) async {
    try {
      final request = Request(resource: 'auth/password-reset', body: {'email': email});
      final Response response = await client!.post(request);
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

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

  Future<void> saveCredentials(String email, String password) async {
    await storageService.setSecureValue(key: Constants.emailKeyStorage, value: email);
    await storageService.setSecureValue(key: Constants.passwordKeyStorage, value: password);
  }

  Future<void> removeCredentials() async {
    await storageService.deleteSecureValue(key: Constants.emailKeyStorage);
    await storageService.deleteSecureValue(key: Constants.passwordKeyStorage);
  }

  Future<void> saveAcceptedTermsOfUse() async {
    final token = SessionManager.instance.user?.token;
    final accessToken = 'Bearer $token';

    final request = Request(
      resource: 'auth/aceitar-termos-de-uso',
      headers: {'Authorization': accessToken},
    );
    final response = await client!.patch(request, '');
  }
}
