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
    final url = type == null
        ? ApiHost.baseURL
        : (AsyncHttpClient.baseUrl[type] ?? ApiHost.baseURL);
    
    // Adiciona headers do Cloudflare Access apenas para APIs internas (api.caveo)
    final headers = <String, dynamic>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    
    if (url.contains('api.caveo')) {
      headers['CF-Access-Client-Id'] = '46149b500964f2d8f9e4f4dffd06ab80.access';
      headers['CF-Access-Client-Secret'] = '506f2878c309daad864e23b666faba4fcd59cc196fb7c98073d82cc1f3398d3a';
    }
    
    return BaseOptions(
      baseUrl: url,
      headers: headers,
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
