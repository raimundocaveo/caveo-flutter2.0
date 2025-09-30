import 'package:result_dart/result_dart.dart';

class GetAllowedCitiesListOutput {
  final String code;
  final String name;
  final String uf;
  final String displayName;

  GetAllowedCitiesListOutput({
    required this.code,
    required this.name,
    required this.uf,
    required this.displayName,
  });
}

class GetAllowedCitiesOutputRepository {
  final bool allowChange;

  List<GetAllowedCitiesListOutput> cities;

  GetAllowedCitiesOutputRepository({
    required this.allowChange,
    required this.cities,
  });
}

abstract class GetAllowedCitiesRepository {
  AsyncResult<GetAllowedCitiesOutputRepository> getAllowedCities(
    String documentNumber,
  );
}
