import 'package:dio/dio.dart';

import '../../../api/setup/api_host.dart';
import '../../../features/auth/services/auth_storage.dart';
import 'base_async_result_http_client.dart';

enum HttpClientType {
  apiProd,
  painelAdmin,
  bankingAccounts,
  bankingTransactions,
  communicationService,
  accountingService,
}

final class AsyncHttpClient extends BaseAsyncResultDioClient {
  AsyncHttpClient({
    HttpClientType? type = HttpClientType.apiProd,
    required AuthStorage authStorage,
  }) : super(AsyncHttpClient._createBaseOptions(type), authStorage);

  static Map<HttpClientType, String> get baseUrl => {
        HttpClientType.apiProd: ApiHost.baseURL,
        HttpClientType.painelAdmin: ApiHost.painelAdminApiBaseUrl,
        HttpClientType.bankingAccounts: ApiHost.bankingAccountsBaseURL,
        HttpClientType.bankingTransactions: ApiHost.bankingTransfesBaseURL,
        HttpClientType.communicationService:
            ApiHost.communicationServiceBaseUrl,
        HttpClientType.accountingService: ApiHost.accountingBaseURL,
      };

  static BaseOptions _createBaseOptions(HttpClientType? type) {
    return BaseOptions(
      baseUrl: type == null
          ? ApiHost.baseURL
          : (AsyncHttpClient.baseUrl[type] ?? ApiHost.baseURL),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );
  }
}

final class AsyncHttpClientPainelAdmin extends AsyncHttpClient {
  AsyncHttpClientPainelAdmin({required super.authStorage})
      : super(type: HttpClientType.painelAdmin);
}

final class AsyncHttpClientBankingAccounts extends AsyncHttpClient {
  AsyncHttpClientBankingAccounts({required super.authStorage})
      : super(type: HttpClientType.bankingAccounts);
}

final class AsyncHttpClientBankingTransactions extends AsyncHttpClient {
  AsyncHttpClientBankingTransactions({required super.authStorage})
      : super(type: HttpClientType.bankingTransactions);
}

final class AsyncHttpClientCommunicationService extends AsyncHttpClient {
  AsyncHttpClientCommunicationService({required super.authStorage})
      : super(type: HttpClientType.communicationService);
}
