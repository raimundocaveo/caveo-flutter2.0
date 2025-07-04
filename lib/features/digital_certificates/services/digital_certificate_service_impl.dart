import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/v2/async_http_client.dart';
import '../../../../support/extensions/async_result_exception.dart';
import '../data/models/digital_certificate_place.dart';
import '../personal/domain/models/get_digital_certificate_places_response.dart';
import 'digital_certificate_service.dart';

class DigitalCertificateServiceImpl implements DigitalCertificateService {
  final AsyncHttpClient _httpClient;

  DigitalCertificateServiceImpl({
    required AsyncHttpClient httpClient,
  }) : _httpClient = httpClient;

  @override
  AsyncResult<List<DigitalCertificatePlace>> getDigitalCertificatePlaces() async {
    try {
      final result = await _httpClient.get(
        '/digital-certificate/places',
      );

      final response = result.getOrNull();

      if (response == null) {
        return Failure(AsyncResultException('Erro ao buscar locais de agendamento'));
      }

      final data = GetDigitalCertificatePlacesResponse.fromJson(response.data);

      return Success(data.places);
    } on DioException catch (e) {
      return Failure(AsyncResultException('Erro ao buscar locais de agendamento: $e'));
    } on Exception catch (e) {
      return Failure(AsyncResultException('Erro ao buscar locais de agendamento: $e'));
    }
  }
}
