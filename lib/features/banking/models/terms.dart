class Term {
  final int id;
  final String rawText;
  final String version;
  final String kind;
  final String createdAt;
  final String updatedAt;

  Term({
    required this.id,
    required this.rawText,
    required this.version,
    required this.kind,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Term.fromJson(Map<String, dynamic> json) {
    return Term(
      id: json['id'],
      rawText: json['rawText'],
      version: json['version'],
      kind: json['kind'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  static List<Term> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => Term.fromJson(json)).toList();
  }
}
