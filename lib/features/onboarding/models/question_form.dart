import 'dart:convert';

class QuestionForm {
  String label;
  String value;
  String response;
  String next;

  QuestionForm.fromMap(Map<String, dynamic> map)
      : label = map['label'],
        value = map['value'] ?? '',
        response = map['response'],
        next = map['next'];

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'label': label,
      'value': value,
      'response': response,
      'next': next,
    };
  }

  String toJson() => json.encode(toMap());
}
