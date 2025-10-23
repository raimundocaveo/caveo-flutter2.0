import 'package:flutter/foundation.dart';

import '../../.env.dart' as env;
import '../../support/utils/session_manager.dart';

class ApiHost {
  static String get baseURL {
    if (kDebugMode) {
      return '${env.BASE_API_URL_STAGING}/api';
    }

    return '${env.BASE_API_URL_PRODUCTION}/api';
  }

  static String get bankingAccountsBaseURL {
    if (kDebugMode) {
      return env.BASE_API_BANKING_ACCOUNTS_STAGING;
    }

    return env.BASE_API_BANKING_ACCOUNTS_PRODUCTION;
  }

  static String get bankingTransfesBaseURL {
    if (kDebugMode) {
      return env.BASE_API_BANKING_TRANSFERS_STAGING;
    }

    return env.BASE_API_BANKING_TRANSFERS_PRODUCTION;
  }

  static String get accountingBaseURL {
    if (kDebugMode) {
      return env.BASE_API_ACCOUNTING_STAGING;
    }

    return env.BASE_API_ACCOUNTING_PRODUCTION;
  }

  static String get communicationServiceBaseUrl {
    if (kDebugMode) {
      return env.BASE_API_COMMUNICATION_SERVICE_STAGING;
    }

    return env.BASE_API_COMMUNICATION_SERVICE_PRODUCTION;
  }

  static String get painelAdminApiBaseUrl {
    if (kDebugMode) {
      return env.BASE_API_PAINEL_ADMIN_API_STAGING;
    }

    return env.BASE_API_PAINEL_ADMIN_API_PRODUCTION;
  }

  static Future<Map<String, dynamic>> get sessionHeaders async {
    final token =
        await SessionManager.instance.secureStorage.read(key: 'token');

    final accessToken = 'Bearer $token';

    return <String, dynamic>{'Authorization': accessToken};
  }
}
