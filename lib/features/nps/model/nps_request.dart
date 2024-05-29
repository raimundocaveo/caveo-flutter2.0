class NpsRequest {
  final int value;
  final String? comment;

  NpsRequest({
    required this.value,
    this.comment,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': value,
      'comment': comment,
    };
  }
}
