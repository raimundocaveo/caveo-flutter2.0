extension DynamicExtension on dynamic {
  bool isNull() {
    return this == null;
  }
}

extension BooleanExtension on bool? {
  bool isTrue() {
    return this == true;
  }

  bool isFalse() {
    return this == false;
  }
}
