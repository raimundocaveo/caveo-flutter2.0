import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import '../../../../support/extensions/async_result_exception.dart';
import '../../../config/config_provider.dart';
import '../../../shared/services/logger/logger.dart';
import '../data/enums/terms_kind_enum.dart';
import '../data/models/get_terms_response.dart';
import 'terms_service.dart';

class TermsServiceImpl implements TermsService {
  final AsyncHttpClientPainelAdmin _httpClient;

  TermsServiceImpl({
    required AsyncHttpClientPainelAdmin httpClient,
  }) : _httpClient = httpClient;

  @override
  AsyncResult<GetTermsResponse> getTerms() async {
    try {
      final result = await _httpClient.get(
        '/unsigned-terms',
      );

      final response = result.getOrNull();

      if (response == null) {
        LoggerService.error(
          'Erro ao buscar termos',
          metadata: LoggerMetadata(
            resource: 'TermsServiceImpl',
            additionalData: {'action': 'get_terms'},
            response: {
              'error_message': response.toString(),
            },
          ),
        );

        return Failure(AsyncResultException('Erro ao buscar termos'));
      }

      // Handle empty array response
      final responseData = response.data;
      final List<dynamic> termsList;
      
      if (responseData is List) {
        termsList = responseData;
      } else if (responseData is Map) {
        // If it's a Map, try to extract a list or wrap as empty
        return Failure(AsyncResultException('Formato de resposta inesperado'));
      } else {
        termsList = [];
      }

      final terms = GetTermsResponse.fromJson(termsList);

      return Success(terms);
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar termos',
        metadata: LoggerMetadata(
          resource: 'TermsServiceImpl',
          additionalData: {'action': 'get_terms'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return Failure(AsyncResultException('Erro ao buscar termos: $e'));
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar termos',
        metadata: LoggerMetadata(
          resource: 'TermsServiceImpl',
          additionalData: {'action': 'get_terms'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return Failure(AsyncResultException('Erro ao buscar termos: $e'));
    }
  }

  AsyncResult<Map<String, dynamic>> getIpInfo() async {
    try {
      final dio = Dio();
      final token = ConfigProvider.instance.ipInfoToken;

      dio.options.headers['Authorization'] = 'Bearer $token';

      final result = await dio.get('https://ipinfo.io/json');

      if (result.statusCode != 200) {
        LoggerService.error(
          'Erro ao buscar IP',
          metadata: LoggerMetadata(
            resource: 'TermsServiceImpl',
            additionalData: {'action': 'get_ip_info'},
            response: {
              'error_message': result.data.toString(),
            },
          ),
        );
        return Failure(
            AsyncResultException('Erro ao buscar IP: ${result.data}'));
      }

      return Success({
        'ip': result.data['ip'],
      });
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar IP',
        metadata: LoggerMetadata(
          resource: 'TermsServiceImpl',
          additionalData: {'action': 'get_ip_info'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return Failure(AsyncResultException('Erro ao buscar IP: $e'));
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar IP',
        metadata: LoggerMetadata(
          resource: 'TermsServiceImpl',
          additionalData: {'action': 'get_ip_info'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return Failure(AsyncResultException('Erro ao buscar IP: $e'));
    }
  }

  @override
  AsyncResult<void> acceptTerms(
      List<int> termIds, double latitude, double longitude) async {
    try {
      final ipAddress = await getIpInfo();

      final ipInfo = ipAddress.getOrThrow();

      await _httpClient.post('/terms/accept', body: {
        'termIds': termIds,
        'ip_address': ipInfo['ip'],
        'lat': latitude,
        'long': longitude,
      });

      return const Success(unit);
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao aceitar termos',
        metadata: LoggerMetadata(
          resource: 'TermsServiceImpl',
          additionalData: {'action': 'accept_terms'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return Failure(AsyncResultException('Erro ao aceitar termos: $e'));
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao aceitar termos',
        metadata: LoggerMetadata(
          resource: 'TermsServiceImpl',
          additionalData: {'action': 'accept_terms'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return Failure(AsyncResultException('Erro ao aceitar termos: $e'));
    }
  }

  @override
  AsyncResult<Term> getLatestTermByKind(TermsKindEnum kind) async {
    try {
      final result = await _httpClient.get(
        '/terms/latest',
        queryParameters: {'kind': kind.serialized},
      );

      final response = result.getOrNull()?.data;

      if (response == null) {
        LoggerService.error(
          'Nenhum termo encontrado',
          metadata: LoggerMetadata(
            resource: 'TermsServiceImpl',
            additionalData: {'action': 'get_latest_term_by_kind'},
            response: {
              'error_message': response.toString(),
            },
          ),
        );
        return Failure(AsyncResultException('Nenhum termo encontrado'));
      }

      final term = Term.fromJson(response);

      return Success(term);
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar termo',
        metadata: LoggerMetadata(
          resource: 'TermsServiceImpl',
          additionalData: {'action': 'get_latest_term_by_kind'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return Failure(AsyncResultException('Erro ao buscar termo: $e'));
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar termo',
        metadata: LoggerMetadata(
          resource: 'TermsServiceImpl',
          additionalData: {'action': 'get_latest_term_by_kind'},
          response: {
            'error_message': e.toString(),
            'stack_trace': stackTrace.toString(),
          },
        ),
      );
      return Failure(AsyncResultException('Erro ao buscar termo: $e'));
    }
  }
}
