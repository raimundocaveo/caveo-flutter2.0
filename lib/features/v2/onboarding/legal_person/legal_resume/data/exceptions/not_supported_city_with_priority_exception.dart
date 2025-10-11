import '../../../../data/models/get_opening_cities_response.dart';

class NotSupportedCityWithPriorityException implements Exception {
  final PriorityCity priorityCity;
  final OpeningState state;

  NotSupportedCityWithPriorityException(this.priorityCity, this.state);
}
