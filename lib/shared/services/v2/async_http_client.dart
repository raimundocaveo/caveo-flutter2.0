import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../api/setup/api_host.dart';
import '../../../features/auth/services/auth_storage.dart';
import '../../../support/extensions/async_result_exception.dart';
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
  AsyncHttpClientPainelAdmin({required AuthStorage authStorage})
      : super(
          type: HttpClientType.painelAdmin,
          authStorage: authStorage,
        );
}

final class AsyncHttpClientBankingAccounts extends AsyncHttpClient {
  AsyncHttpClientBankingAccounts({required AuthStorage authStorage})
      : super(
          type: HttpClientType.bankingAccounts,
          authStorage: authStorage,
        );
}

final class AsyncHttpClientBankingTransactions extends AsyncHttpClient {
  AsyncHttpClientBankingTransactions({required AuthStorage authStorage})
      : super(
          type: HttpClientType.bankingTransactions,
          authStorage: authStorage,
        );
}

final class AsyncHttpClientCommunicationService extends AsyncHttpClient {
  AsyncHttpClientCommunicationService({required AuthStorage authStorage})
      : super(
          type: HttpClientType.communicationService,
          authStorage: authStorage,
        );
}

final class AsyncHttpClientAccountingService extends AsyncHttpClient {
  AsyncHttpClientAccountingService({required AuthStorage authStorage})
      : super(
          type: HttpClientType.accountingService,
          authStorage: authStorage,
        );

  @override
  AsyncResult<Response> post(
    String resource, {
    Map<String, String>? headers,
    Object? body,
  }) async {
    try {
      final response = await super.dio.post(
            resource,
            data: body,
            options: Options(headers: headers),
          );

      return Success(response);
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data['error'] ?? 'Ocorreu um erro inesperado';
      return Failure(AsyncResultException(errorMessage));
    } on Exception catch (_) {
      return Failure(AsyncResultException('Ocorreu um erro inesperado'));
    }
  }
}
