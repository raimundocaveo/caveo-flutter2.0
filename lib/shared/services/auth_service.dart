import 'package:caveo/shared/repositories/apiclient.dart';
import 'package:caveo/shared/repositories/request.dart';
import 'package:dio/dio.dart';

class AuthService {
  ApiClient client;

  AuthService({this.client});

  Future<dynamic> register(String username, String name, String password) {}

  Future<dynamic> login(String username, String password) async {
    Request request = Request(
        resource: "auth/login",
        body: {"username": username, "password": password});
    Response response = await client.post(request);
    return response;
  }

  Future<dynamic> verify(String token) {}

  Future<dynamic> refresh(String token) {}
}
