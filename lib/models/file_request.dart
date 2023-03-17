class FileRequest {
  int type;
  String title;
  String base64;
  int enterpriseId;

  FileRequest({
    required this.type,
    required this.title,
    required this.base64,
    required this.enterpriseId,
  });

  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'title': title,
      'base64': base64,
      'enterpriseId': enterpriseId,
    };
  }
}
