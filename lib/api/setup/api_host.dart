import '../../config/config_provider.dart';
import '../../features/auth/services/auth_storage_impl.dart';
import '../../shared/services/storage_service.dart';
import '../../support/utils/session_manager.dart';

class ApiHost {
  static String get baseURL {
    return '${ConfigProvider.instance.baseUrl}/api';
  }

  static String get bankingAccountsBaseURL {
    return ConfigProvider.instance.bankingAccountsBaseURL.toString();
  }

  static String get bankingTransfesBaseURL {
    return ConfigProvider.instance.bankingTransactionsBaseURL.toString();
  }

  static String get accountingBaseURL {
    return ConfigProvider.instance.accountingBaseURL.toString();
  }

  static String get communicationServiceBaseUrl {
    return ConfigProvider.instance.communicationServiceBaseURL.toString();
  }

  static String get painelAdminApiBaseUrl {
    return ConfigProvider.instance.painelAdminApiBaseURL.toString();
  }

  static Future<Map<String, dynamic>> get sessionHeaders async {
    final tokensResult = await AuthStorageImpl(
      StorageService(SessionManager.instance.secureStorage),
      SessionManager.instance,
    ).getTokens();
    
    final token = tokensResult.getOrNull()?.token;

    if (tokensResult.isError() || token == null) {
      return <String, dynamic>{};
    }

    final accessToken = 'Bearer $token';

    return <String, dynamic>{'Authorization': accessToken};
  }
}
