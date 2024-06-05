class NpsRequest {
  final int id;
  final int userId;
  final String type;
  final bool hasAnswered;
  final int? value;
  final String? comment;

  NpsRequest({
    required this.id,
    required this.userId,
    required this.type,
    required this.hasAnswered,
    this.value,
    this.comment,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'user_id': userId,
      'type': type,
      'has_answered': hasAnswered,
      if (value != null) 'value': value,
      if (comment != null) 'comment': comment,
    };
  }
}
