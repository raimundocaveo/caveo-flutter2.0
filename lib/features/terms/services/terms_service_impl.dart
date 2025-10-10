import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import '../../../../support/extensions/async_result_exception.dart';
import '../../../.env.dart' as env;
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
        return Failure(AsyncResultException('Erro ao buscar termos'));
      }

      final terms = GetTermsResponse.fromJson(response.data);

      return Success(terms);
    } on DioException catch (e) {
      return Failure(AsyncResultException('Erro ao buscar termos: $e'));
    } on Exception catch (e) {
      return Failure(AsyncResultException('Erro ao buscar termos: $e'));
    }
  }

  AsyncResult<Map<String, dynamic>> getIpInfo() async {
    try {
      final dio = Dio();
      const token = env.IP_INFO_TOKEN;

      dio.options.headers['Authorization'] = 'Bearer $token';

      final result = await dio.get('https://ipinfo.io/json');

      if (result.statusCode != 200) {
        return Failure(AsyncResultException('Erro ao buscar IP'));
      }

      return Success({
        'ip': result.data['ip'],
      });
    } on DioException catch (e) {
      return Failure(AsyncResultException('Erro ao buscar IP: $e'));
    } on Exception catch (e) {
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
    } on DioException catch (e) {
      return Failure(AsyncResultException('Erro ao aceitar termos: $e'));
    } on Exception catch (e) {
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
        return Failure(AsyncResultException('Nenhum termo encontrado'));
      }

      final term = Term.fromJson(response);

      return Success(term);
    } on DioException catch (e) {
      return Failure(AsyncResultException('Erro ao buscar termo: $e'));
    } on Exception catch (e) {
      return Failure(AsyncResultException('Erro ao buscar termo: $e'));
    }
  }
}
