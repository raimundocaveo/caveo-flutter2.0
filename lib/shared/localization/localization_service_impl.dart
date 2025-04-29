import 'package:result_dart/result_dart.dart';
import 'package:result_dart/src/types.dart';

import '../services/v2/async_http_client.dart';
import 'localization_service.dart';

class LocalizationServiceImpl implements LocalizationService {
  final AsyncHttpClient httpClient;

  LocalizationServiceImpl({
    required this.httpClient,
  });

  @override
  AsyncResult<List<LocalizationServiceCitiesOutput>> getCities() async {
    final response = await this.httpClient.get(
      '/cidades',
      queryParameters: {
        "filter": 'a',
      },
    );

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar cidades'));
    }

    final data = response.getOrNull()?.data;
    if (data == null) {
      return Failure(Exception('Erro ao buscar cidades'));
    }

    final cities = data
        .map<LocalizationServiceCitiesOutput>(
            (city) => LocalizationServiceCitiesOutput(
                  id: city['id'],
                  name: city['name'],
                  uf: LocalizationServiceStateOutput(
                    id: city['uf']['id'],
                    name: city['uf']['name'],
                    acronym: city['uf']['isoCode'],
                    isSupported: city['uf']['isSupported'],
                  ),
                  isSupported: city['is_supported'],
                  addressType: city['address_type'],
                ))
        .toList();
    return Success(cities);
  }
}
