class AllowedCityApiModel {
  final String code;
  final String name;
  final String uf;
  final String displayName;

  AllowedCityApiModel({
    required this.code,
    required this.name,
    required this.uf,
    required this.displayName,
  });

  factory AllowedCityApiModel.fromJson(Map<String, dynamic> json) {
    return AllowedCityApiModel(
      code: json['code'] as String,
      name: json['name'] as String,
      uf: json['uf'] as String,
      displayName: json['displayName'] as String,
    );
  }
}

class AllowedCitiesAPIModel {
  final bool allowChange;
  final List<AllowedCityApiModel> cities;

  AllowedCitiesAPIModel({
    required this.allowChange,
    required this.cities,
  });

  factory AllowedCitiesAPIModel.fromJson(Map<String, dynamic> json) {
    return AllowedCitiesAPIModel(
      allowChange: json['allowChange'] as bool,
      cities: (json['cities'] as List? ?? [])
          .cast<Map<String, dynamic>>()
          .map((cityJson) => AllowedCityApiModel.fromJson(cityJson))
          .toList(),
    );
  }
}
