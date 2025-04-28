class NotSupportedCityException implements Exception {
  final String city;
  final String state;

  NotSupportedCityException(this.city, this.state);
}
