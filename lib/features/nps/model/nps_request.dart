class NpsRequest {
  final int? value;
  final String npsType;
  final String? comment;
  final bool hasAnswered;

  NpsRequest({
    required this.value,
    required this.npsType,
    required this.hasAnswered,
    this.comment,
  });

  Map<String, dynamic> toMap2() {
    return <String, dynamic>{
      'value': value,
      'comment': comment,
      'has_answered': hasAnswered,
      'nps_type': npsType,
    };
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      if (value != null) 'value': value,
      if (comment != null) 'comment': comment,
      'has_answered': hasAnswered,
      'nps_type': npsType,
    };
  }
}
