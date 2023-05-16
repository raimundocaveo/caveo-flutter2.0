class FileRequest {
  int type;
  int? subtype;
  String title;
  String base64;
  String? enterpriseId;

  FileRequest({
    required this.type,
    required this.title,
    required this.base64,
    required this.subtype,
    required this.enterpriseId,
  });

  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'title': title,
      'base64': base64,
      'subtype': subtype,
      'enterpriseId': enterpriseId,
    };
  }
}
