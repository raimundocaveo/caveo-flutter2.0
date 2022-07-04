import 'package:flutter/foundation.dart';

import '../../shared/services/auth_service.dart';

class ApiHost {
  static String get versionPath => 'v1';

  static String get baseURL {
    if (kDebugMode) {
      return 'https://staging.caveo.jera.com.br/api';
    } else {
      return 'https://api.caveo.jera.com.br/api';
    }
  }

  static Future<Map<String, dynamic>> get sessionHeaders async {
    final accessToken = 'Bearer ${await AuthService.accessToken()}';

    return <String, dynamic>{'Authorization': accessToken};
  }
}
