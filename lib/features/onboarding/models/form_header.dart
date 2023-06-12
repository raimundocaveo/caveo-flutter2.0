class FormHeader {
  String currentQuestion;
  final int type;
  final String version;
  final String description;
  final String lastChanges;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentQuestion': currentQuestion,
      'type': type,
      'version': version,
      'description': description,
      'lastChanges': lastChanges,
    };
  }

  FormHeader.fromMap(Map<String, dynamic> map)
      : currentQuestion = map['currentQuestion'],
        type = map['type'],
        version = map['version'],
        description = map['description'],
        lastChanges = map['lastChanges'];
}
