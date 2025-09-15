import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../api/setup/api_host.dart';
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
  }) : super(
          AsyncHttpClient._createBaseOptions(type),
        );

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
  AsyncHttpClientPainelAdmin() : super(type: HttpClientType.painelAdmin);
}

final class AsyncHttpClientBankingAccounts extends AsyncHttpClient {
  AsyncHttpClientBankingAccounts()
      : super(type: HttpClientType.bankingAccounts);
}

final class AsyncHttpClientBankingTransactions extends AsyncHttpClient {
  AsyncHttpClientBankingTransactions()
      : super(type: HttpClientType.bankingTransactions);
}

final class AsyncHttpClientCommunicationService extends AsyncHttpClient {
  AsyncHttpClientCommunicationService()
      : super(type: HttpClientType.communicationService);
}

final class AsyncHttpClientAccountingService extends AsyncHttpClient {
  AsyncHttpClientAccountingService()
      : super(type: HttpClientType.accountingService);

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
