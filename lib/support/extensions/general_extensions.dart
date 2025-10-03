extension DynamicExtension on dynamic {
  bool isNull() => this == null;
  bool isNotNull() => this != null;
}

extension BooleanExtension on bool? {
  bool isTrue() => this == true;
  bool isFalse() => this == false;
}

class ValidationException implements Exception {
  final String message;
  ValidationException(this.message);
  @override
  String toString() => message;
}
