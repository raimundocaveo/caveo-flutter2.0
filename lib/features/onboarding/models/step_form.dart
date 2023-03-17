import 'dart:convert';

import 'question_form.dart';

class StepForm {
  String id;
  String title;
  String kind;
  String label;
  String? previous;
  String description;
  List<QuestionForm> answer;

  StepForm.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        title = map['title'],
        kind = map['kind'],
        label = map['label'],
        previous = map['previous'],
        description = map['description'],
        answer = List<QuestionForm>.from(map['answer']?.map((e) => QuestionForm.fromMap(e)));

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'kind': kind,
      'label': label,
      'previous': previous ?? '',
      'description': description,
      'answer': answer.map((x) => x.toMap()).toList(),
    };
  }

  String toJson() => json.encode(toMap());
}
