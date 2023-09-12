import 'package:flutter/foundation.dart';

import '../../support/utils/session_manager.dart';

class ApiHost {
  static String get baseURL {
    if (kDebugMode) {
      return 'https://staging.caveo.jera.com.br/api';
    } else {
      return 'https://api.caveo.jera.com.br/api';
    }
  }

  static Future<Map<String, dynamic>> get sessionHeaders async {
    final token = SessionManager.instance.user?.token;
    final accessToken = 'Bearer $token';

    return <String, dynamic>{'Authorization': accessToken};
  }
}
