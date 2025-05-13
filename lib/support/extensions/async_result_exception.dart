class AsyncResultException implements Exception {
  final String message;
  AsyncResultException(this.message);

  @override
  String toString() => message;
}
