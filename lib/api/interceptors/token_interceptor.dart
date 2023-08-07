import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/utils/session_manager.dart';

class TokenExpiredInterceptor extends QueuedInterceptor {
  final SessionManagerProtocol sessionManager;

  TokenExpiredInterceptor({
    required this.sessionManager,
  });

  @override
  Future<void> onError(DioError err, ErrorInterceptorHandler handler) async {
    final response = err.response;

    if (response == null) {
      return super.onError(err, handler);
    }

    if (response.statusCode == 401 && sessionManager.hasSession) {
      final preferences = await SharedPreferences.getInstance();
      const secureStorage = FlutterSecureStorage();

      await secureStorage.deleteAll();
      await preferences.clear();
      await sessionManager.removeSession();
    }

    super.onError(err, handler);
  }
}
