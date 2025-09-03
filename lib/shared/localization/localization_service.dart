import 'package:result_dart/result_dart.dart';

import '../../features/v2/onboarding/data/models/get_opening_cities_response.dart';

class LocalizationServiceStateOutput {
  final String id;
  final String name;
  final bool isSupported;

  const LocalizationServiceStateOutput({
    required this.id,
    required this.name,
    required this.isSupported,
  });
}

class LocalizationServiceCitiesOutput {
  final String id;
  final String name;
  final LocalizationServiceStateOutput uf;
  final PropertyType propertyType;

  const LocalizationServiceCitiesOutput({
    required this.id,
    required this.name,
    required this.uf,
    this.propertyType = PropertyType.coworking,
  });
}

abstract interface class LocalizationService {
  AsyncResult<List<LocalizationServiceCitiesOutput>> getCities({
    String? name,
  });
  AsyncResult<OpeningCity> getCity({
    required String name,
    required String uf,
  });
}
