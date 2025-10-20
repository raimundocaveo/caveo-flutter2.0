
import '../../config/config_provider.dart';
import '../../support/utils/session_manager.dart';

class ApiHost {
  static String get baseURL {
    return '${ConfigProvider.instance.baseUrl}/api';
  }

  static String get bankingAccountsBaseURL {
    return ConfigProvider.instance.baseUrl.toString();
  }

  static String get bankingTransfesBaseURL {
    return ConfigProvider.instance.baseUrl.toString();
  }

  static String get accountingBaseURL {
    return ConfigProvider.instance.baseAdminUrl.toString();
  }

  static String get communicationServiceBaseUrl {
    return ConfigProvider.instance.baseAdminUrl.toString();
  }

  static String get painelAdminApiBaseUrl {
    return ConfigProvider.instance.baseAdminUrl.toString();
  }

  static Future<Map<String, dynamic>> get sessionHeaders async {
    final token =
        await SessionManager.instance.secureStorage.read(key: 'token');

    final accessToken = 'Bearer $token';

    return <String, dynamic>{'Authorization': accessToken};
  }
}
