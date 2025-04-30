import 'package:result_dart/result_dart.dart';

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

  const LocalizationServiceCitiesOutput({
    required this.id,
    required this.name,
    required this.uf,
  });
}

abstract interface class LocalizationService {
  AsyncResult<List<LocalizationServiceCitiesOutput>> getCities({
    String? name,
  });
}
