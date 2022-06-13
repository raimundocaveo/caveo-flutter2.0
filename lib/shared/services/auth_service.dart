import 'package:dio/dio.dart';

import '../models/myself_model.dart';
import '../models/usuario_model.dart';
import '../repositories/apiclient.dart';
import '../repositories/request.dart';
import 'storage_service.dart';

enum AuthenticationStatus { connected, never_connected, not_authorized, unknown }

class AuthService {
  ApiClient client;
  final storageService = StorageService();
  Myself _myselfCache;

  AuthService({this.client});

  Future<dynamic> register(Usuario usuario) async {
    Request request = Request(resource: 'auth/register', body: usuario.toJson());
    Response response = await client.post(request);
    return response;
  }

  Future<dynamic> login(String username, String password) async {
    String access;
    Request request = Request(resource: 'auth/login', body: {'username': username, 'password': password});
    Response response = await client.post(request);

    if (response.statusCode == 200) {
      String refresh = response.data['refresh'];
      access = response.data['access'];
      await saveTokens(refresh, access);
    }

    return response;
  }

  Future<dynamic> changePassword(String password) async {
    String accessToken = 'Bearer ${await AuthService.accessToken()}';
    Request request =
        Request(resource: 'auth/change-password', headers: {'Authorization': accessToken}, body: {'new': password});
    Response response = await client.post(request);

    return response;
  }

  Future<String> whatsAppNumber() async {
    final token = await AuthService.accessToken();
    final accessToken = await 'Bearer ${token}';
    final request = Request(resource: 'app-informacoes', headers: {'Authorization': accessToken});
    Response response = await client.getSimple(request);

    return response.data['informacoes']['numero_whatsapp'];
  }

  Future<bool> verifyEmail(String email) async {
    try {
      Request request = Request(resource: 'auth/verify-email', body: {'email': email});
      Response response = await client.post(request);
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  Future<Myself> myself({bool force = false}) async {
    if (_myselfCache != null && !force) return _myselfCache;
    final token = await AuthService.accessToken();
    final accessToken = await 'Bearer ${token}';
    final request = Request(resource: 'auth/myself', headers: {'Authorization': accessToken});
    final response = await client.getSimple(request);

    if (response.statusCode == 200) {
      final myself = Myself.fromJson(response.data);
      _myselfCache = myself;
      return _myselfCache;
    } else {
      _myselfCache = null;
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
    final response = await client.patch(request, id);

    if (response.statusCode == 200) {
      return response.data['avatar'];
    }
  }

  Future<dynamic> logout() async {
    _myselfCache = null;
    await clearTokens();
  }

  Future<String> updateAccount({String phoneNumber, String crm}) async {
    final token = await AuthService.accessToken();
    final accessToken = await 'Bearer ${token}';
    final request = Request(resource: 'auth/update-user', headers: {'Authorization':
    accessToken}, body: {'account' : {'telefone': phoneNumber}, 'profile': {'crm': crm}});
    final response = await client.put(request, '');


    return response.data['message'];
  }

  Future<bool>  passwordReset(String email) async  {
    try{
      Request request = Request(resource: 'auth/password-reset', body: {'email': email});
      Response response = await client.post(request);
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  Future<dynamic> verify({String token}) async {
    final _token = token ?? await accessToken();
    Request request = Request(resource: 'auth/verify', body: {'token': _token});
    return client.post(request);
  }

  Future<bool> isAuthenticated() async {
    try {
      final token = await accessToken();
      if (token == null) return false;
      Response response = await verify(token: token);
      return response.statusCode == 200;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<dynamic> refresh() async {
    final refresh = await refreshToken();
    Request request = Request(resource: 'auth/refresh', body: {'refresh': refresh});
    Response response = await client.post(request);

    if (response.statusCode == 200) {
      String refresh = response.data['refresh'];
      String access = response.data['access'];
      saveTokens(refresh, access);
    }

    return response;
  }

  Future registerDeviceTokenFirebase(String tokenFirebase) async {
    final token = await AuthService.accessToken();
    final accessToken = await 'Bearer ${token}';
    final request =
        Request(resource: '/device', headers: {'Authorization': accessToken}, body: {'device_id': tokenFirebase});
    return await client.post(request);
  }

  static Future<String> accessToken() async {
    var storage = StorageService();
    return storage.getSecureValue(key: 'access_token');
  }

  static Future<String> refreshToken() async {
    var storage = StorageService();
    return storage.getSecureValue(key: 'refresh_token');
  }

  Future<void> saveTokens(String refresh, String access) async {
    await storageService.setSecureValue(key: 'refresh_token', value: refresh);
    await storageService.setSecureValue(key: 'access_token', value: access);
  }

  Future<void> clearTokens() async {
    await storageService.deleteSecureValue(key: 'refresh_token');
    await storageService.deleteSecureValue(key: 'access_token');
  }

  removeTokens() async {
    await storageService.deleteSecureValue(key: 'access_token');
    await storageService.deleteSecureValue(key: 'refresh_token');
  }
}
