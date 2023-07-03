extension DynamicExtension on dynamic {
  bool isNull() => this == null;
}

extension BooleanExtension on bool? {
  bool isTrue() => this == true;
  bool isFalse() => this == false;
}
