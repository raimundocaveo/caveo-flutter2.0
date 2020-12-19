import 'package:caveo/shared/models/usuario_model.dart';
import 'package:caveo/shared/models/myself_model.dart';
import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/repositories/request.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

enum AuthenticationStatus {
  connected,
  never_connected,
  not_authorized,
  unknown
}

class AuthService {
  ApiClient client;
  final storage = FlutterSecureStorage();
  Myself _myselfCache;

  AuthService({this.client});

  Future<dynamic> register(Usuario usuario) async {
    Request request = Request(resource: "auth/register", body: usuario.toJson());
    Response response = await client.post(request);
    return response;
  }

  Future<dynamic> login(String username, String password) async {
    Request request = Request(
        resource: "auth/login",
        body: {"username": username, "password": password});
    Response response = await client.post(request);

    if (response.statusCode == 200) {
      String refresh = response.data['refresh'];
      String access = response.data['access'];
      saveTokens(refresh, access);
    }

    return response;
  }

  Future<Myself> myself() async {
    if(_myselfCache != null) return _myselfCache;

    String accessToken = "Bearer ${await AuthService.accessToken()}";
    Request request = Request(resource: "/auth/myself", headers: {"Authorization": accessToken});
    Response response = await client.getSimple(request);

    if (response.statusCode == 200) {
      Myself myself = Myself.fromJson(response.data);
      _myselfCache = myself;
      return _myselfCache;
    } else {
      _myselfCache = null;
    }

    return Myself();
  }

  Future<dynamic> logout() async {
    await clearTokens();
  }

  Future<dynamic> verify({String token}) async {
    final _token = token ?? await accessToken();
    Request request = Request(resource: "auth/verify", body: {"token": _token});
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
    Request request =
        Request(resource: "auth/refresh", body: {"refresh": refresh});
    Response response = await client.post(request);

    if (response.statusCode == 200) {
      String refresh = response.data['refresh'];
      String access = response.data['access'];
      saveTokens(refresh, access);
    }

    return response;
  }

  static Future<String> accessToken() async {
    final storage = FlutterSecureStorage();
    return storage.read(key: "access_token");
  }

  static Future<String> refreshToken() async {
    final storage = FlutterSecureStorage();
    return storage.read(key: "refresh_token");
  }

  Future<void> saveTokens(String refresh, String access) async {
    await storage.write(key: "refresh_token", value: refresh);
    await storage.write(key: "access_token", value: access);
  }

  Future<void> clearTokens() async {
    await storage.delete(key: "refresh_token");
    await storage.delete(key: "access_token");
  }

  removeTokens() async {
    final storage = FlutterSecureStorage();
    await storage.delete(key: "access_token");
    await storage.delete(key: "refresh_token");
  }
}
