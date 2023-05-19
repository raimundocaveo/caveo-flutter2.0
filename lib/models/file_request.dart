import '../support/enums/document_subtype.dart';
import '../support/enums/document_type.dart';

class FileRequest {
  String title;
  String base64;
  DocumentType type;
  String? enterpriseId;
  DocumentSubtype? subtype;

  FileRequest({
    required this.type,
    required this.title,
    required this.base64,
    required this.subtype,
    required this.enterpriseId,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'base64': base64,
      'type': type.index,
      'subtype': subtype?.index,
      'enterpriseId': enterpriseId,
    };
  }
}
