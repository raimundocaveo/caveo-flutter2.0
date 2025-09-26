import 'package:dio/dio.dart';

import '../../support/utils/session_manager.dart';

class TokenExpiredInterceptor extends QueuedInterceptor {
  final SessionManagerProtocol sessionManager;

  TokenExpiredInterceptor({
    required this.sessionManager,
  });

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final response = err.response;

    if (response == null) {
      return super.onError(err, handler);
    }

    if (response.statusCode == 401 && sessionManager.hasSession) {
      await sessionManager.removeSession();
    }

    super.onError(err, handler);
  }
}
