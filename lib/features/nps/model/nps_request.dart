class NpsRequest {
  final int id;
  final int? value;
  final String npsType;
  final String? comment;
  final bool hasAnswered;

  NpsRequest({
    required this.id,
    required this.npsType,
    required this.hasAnswered,
    this.value,
    this.comment,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'nps_type': npsType,
      'has_answered': hasAnswered,
      if (value != null) 'value': value,
      if (comment != null) 'comment': comment,
    };
  }
}
