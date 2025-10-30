import 'package:result_dart/result_dart.dart';

import '../../features/v2/onboarding/data/models/get_opening_cities_response.dart';
import '../services/v2/async_http_client.dart';
import 'localization_service.dart';

class LocalizationServiceImpl implements LocalizationService {
  final AsyncHttpClient httpClient;

  LocalizationServiceImpl({
    required this.httpClient,
  });

  @override
  AsyncResult<List<LocalizationServiceCitiesOutput>> getCities({
    String? name,
  }) async {
    final response = await httpClient.get(
      '/address',
      queryParameters: {
        'name': name,
      },
    );

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar cidades'));
    }

    final data = response.getOrNull()?.data;
    if (data == null) {
      return Failure(Exception('Erro ao buscar cidades'));
    }

    final citiesJson = data as List<dynamic>;

    final result = GetOpeningCitiesResponse.success(
        cities: citiesJson.map((city) => OpeningCity.fromJson(city)).toList());

    final cities = result.cities
        .map(
          (city) => LocalizationServiceCitiesOutput(
            id: city.id.toString(),
            name: city.name,
            propertyType: _getPropertyType(city),
            uf: LocalizationServiceStateOutput(
              id: city.state.id.toString(),
              name: city.state.name,
              isSupported: city.state.isSupported,
            ),
          ),
        )
        .toList();
    return Success(cities);
  }

  PropertyType _getPropertyType(OpeningCity city) {
    if (city.addressType == null) {
      return PropertyType.coworking;
    }

    if (city.addressType == PropertyType.physicalAddress) {
      return PropertyType.physicalAddress;
    }

    return PropertyType.coworking;
  }

  PropertyType? _mapAddressTypeFromString(dynamic addressType) {
    if (addressType == null) return null;

    final typeString = addressType.toString();
    switch (typeString) {
      case 'PHYSICAL_ADDRESS':
        return PropertyType.physicalAddress;
      case 'COWORKING':
        return PropertyType.coworking;
      case 'BOTH':
        return PropertyType.both;
    }
  }

  @override
  AsyncResult<OpeningCity> getCity(
      {required String name, required String uf}) async {
    final response = await httpClient.get(
      '/cities',
      queryParameters: {'name': name, 'uf': uf},
    );

    if (response.isError()) {
      return Failure(Exception('Erro ao buscar cidade'));
    }

    final data = response.getOrNull()?.data;
    if (data == null) {
      return Failure(Exception('Erro ao buscar cidade'));
    }

    final cityJson = data as Map<String, dynamic>;

    final openingState = OpeningState(
      id: cityJson['stateId'],
      name: cityJson['name'],
      uf: cityJson['uf'],
      isoCode: cityJson['ibgeCode'],
      isSupported: cityJson['isSupported'],
      capitalCity: CapitalCity(name: cityJson['uf'] ?? ''),
      priorityCity: cityJson['priorityCity'] != null
          ? PriorityCity(
              id: cityJson['priorityCity']['id'],
              name: cityJson['priorityCity']['name'])
          : null,
    );

    final city = OpeningCity(
      id: cityJson['id'],
      name: cityJson['name'],
      isSupported: cityJson['isSupported'] ?? true,
      state: openingState,
      addressType: _mapAddressTypeFromString(cityJson['addressType']),
    );

    return Success(city);
  }
}
