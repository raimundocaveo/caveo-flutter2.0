enum DocumentType {
  personal,
  company;
}

class WalletDocument {
  int id;
  int size;
  int? userId;
  String link;
  String title;
  int? enterpriseId;
  DocumentType type;

  WalletDocument.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        title = map['title'],
        link = map['url'],
        size = map['size'],
        userId = map['userId'],
        enterpriseId = map['enterpriseId'],
        type = DocumentType.values[map['type']];
}
