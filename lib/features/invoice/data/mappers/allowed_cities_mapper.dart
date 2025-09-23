import '../../model/allowed_cities_api_model.dart';
import '../repository/get_allowed_cities_repository.dart';

extension AllowedCitiesListMapper on List<AllowedCityApiModel> {
  List<GetAllowedCitiesListOutput> toOutput() {
    return map(
      (e) => GetAllowedCitiesListOutput(
        code: e.code,
        name: e.name,
        uf: e.uf,
        displayName: e.displayName,
      ),
    ).toList();
  }
}

extension AllowedCitiesMapper on AllowedCitiesAPIModel {
  GetAllowedCitiesOutputRepository toOutput() {
    return GetAllowedCitiesOutputRepository(
      allowChange: allowChange,
      cities: cities.toOutput(),
    );
  }
}
