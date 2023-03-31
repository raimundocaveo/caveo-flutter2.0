import 'package:dio/dio.dart';

import '../../support/utils/constants.dart';
import '../models/myself_model.dart';
import '../models/usuario_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/request.dart';
import 'storage_service.dart';

enum AuthenticationStatus { connected, never_connected, not_authorized, unknown }

class AuthService {
  ApiClient? client;
  Myself? _myselfCache;
  final storageService = StorageService();

  AuthService({this.client});

  Future<dynamic> register(Usuario usuario) async {
    final request = Request(resource: 'auth/register', body: usuario.toJson());
    final Response response = await client!.post(request);
    return response;
  }

  Future<dynamic> login(String email, String password) async {
    final request = Request(resource: 'auth/login', body: {'email': email, 'password': password});
    final Response response = await client!.post(request);

    if (response.statusCode == 200) {
      final String token = response.data['token'];
      await saveTokens(token);
      await saveCredentials(email, password);
    }

    return response;
  }

  Future<dynamic> changePassword(String password) async {
    final accessToken = 'Bearer ${await AuthService.accessToken()}';
    final request = Request(
      body: {'password': password},
      resource: 'auth/change-password',
      headers: {'Authorization': accessToken},
    );
    final Response response = await client!.post(request);

    return response;
  }

  Future<String> whatsAppNumber() async {
    final token = await AuthService.accessToken();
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
    final token = await AuthService.accessToken();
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
    final token = await AuthService.accessToken();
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

  Future<dynamic> logout() async {
    _myselfCache = Myself();
    await clearTokens();
  }

  Future<String> updateAccount({required String phoneNumber, required String crm}) async {
    final token = await AuthService.accessToken();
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

  Future<dynamic> verify({String? token}) async {
    final newToken = token ?? await accessToken();
    final request = Request(resource: 'auth/verify', body: {'token': newToken});
    return client!.post(request);
  }

  Future<bool> isAuthenticated() async {
    try {
      final token = await accessToken();
      if (token == null) return false;
      final Response response = await verify(token: token);
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  Future registerDeviceTokenFirebase(String tokenFirebase) async {
    final token = await AuthService.accessToken();
    final accessToken = 'Bearer $token';
    final request = Request(
      resource: 'device',
      body: {'deviceId': tokenFirebase},
      headers: {'Authorization': accessToken},
    );

    return await client!.post(request);
  }

  static Future<String?> accessToken() async {
    final storage = StorageService();
    return storage.getSecureValue(key: 'access_token');
  }

  Future<void> saveTokens(String token) async {
    await storageService.setSecureValue(key: 'access_token', value: token);
  }

  Future<void> clearTokens() async {
    await storageService.deleteSecureValue(key: 'access_token');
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
    final token = await AuthService.accessToken();
    final accessToken = 'Bearer $token';

    final request = Request(
      resource: 'auth/aceitar-termos-de-uso',
      headers: {'Authorization': accessToken},
    );
    final response = await client!.patch(request, '');
  }
}
