import 'package:caveo/shared/repositories/apiclient.dart';

class AuthService {
  ApiClient client;

  AuthService({this.client});

  Future<dynamic> register(String username, String name, String password) {}

  Future<dynamic> login(String username, String password) {}

  Future<dynamic> verify(String token) {}

  Future<dynamic> refresh(String token) {}
}
