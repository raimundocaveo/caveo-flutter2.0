import 'dart:convert';

import 'question_form.dart';

class StepForm {
  String id;
  String title;
  String kind;
  String label;
  String? link;
  String? iconPath;
  String? previous;
  String description;
  String? feedback;
  String? progress;
  List<QuestionForm> answer;

  StepForm.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        iconPath = map['icon'],
        title = map['title'],
        kind = map['kind'],
        link = map['link'],
        label = map['label'],
        previous = map['previous'],
        feedback = map['feedback'],
        progress = map['progress'],
        description = map['description'],
        answer = List<QuestionForm>.from(map['answer'].map((e) => QuestionForm.fromMap(e)));

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'icon': iconPath,
      'progress': progress,
      'title': title,
      'kind': kind,
      'link': link ?? '',
      'label': label,
      'previous': previous ?? '',
      'feedback': feedback ?? '',
      'description': description,
      'answer': answer.map((x) => x.toMap()).toList(),
    };
  }

  String toJson() => json.encode(toMap());
}
