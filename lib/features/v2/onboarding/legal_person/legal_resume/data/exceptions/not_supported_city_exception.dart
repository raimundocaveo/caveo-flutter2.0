import '../../../../data/models/get_opening_cities_response.dart';

class NotSupportedCityException implements Exception {
  final CapitalCity capitalCity;
  final OpeningState state;

  NotSupportedCityException(this.capitalCity, this.state);
}
