import 'package:result_dart/result_dart.dart';

class LocalizationServiceStateOutput {
  final String id;
  final String name;
  final String acronym;
  final bool isSupported;

  const LocalizationServiceStateOutput({
    required this.id,
    required this.name,
    required this.acronym,
    required this.isSupported,
  });
}

class LocalizationServiceCitiesOutput {
  final String id;
  final String name;
  final LocalizationServiceStateOutput uf;
  final bool isSupported;
  final List<String> addressType;

  const LocalizationServiceCitiesOutput({
    required this.id,
    required this.name,
    required this.uf,
    required this.isSupported,
    required this.addressType,
  });
}

abstract interface class LocalizationService {
  AsyncResult<List<LocalizationServiceCitiesOutput>> getCities();
}
