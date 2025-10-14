import 'package:flutter/foundation.dart';

import '../../config/config_provider.dart';
import '../../support/utils/session_manager.dart';

class ApiHost {
  static String get baseURL {
    // BASE_API_URL já vem do ambiente
    return '${ConfigProvider.I.baseUrl}/api';
  }

  static String get bankingAccountsBaseURL {
    return const String.fromEnvironment('BASE_API_BANKING_ACCOUNTS');
  }

  static String get bankingTransfesBaseURL {
    return const String.fromEnvironment('BASE_API_BANKING_TRANSFERS');
  }

  static String get accountingBaseURL {
    return const String.fromEnvironment('BASE_API_ACCOUNTING');
  }

  static String get communicationServiceBaseUrl {
    return const String.fromEnvironment('BASE_API_COMMUNICATION_SERVICE');
  }

  static String get painelAdminApiBaseUrl {
    return const String.fromEnvironment('BASE_API_PAINEL_ADMIN_API');
  }

  static Future<Map<String, dynamic>> get sessionHeaders async {
    final token = SessionManager.instance.user?.token;
    final accessToken = 'Bearer $token';

    return <String, dynamic>{'Authorization': accessToken};
  }
}
