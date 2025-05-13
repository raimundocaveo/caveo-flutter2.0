class NotSupportedStateException implements Exception {
  final String state;

  NotSupportedStateException(this.state);
}
