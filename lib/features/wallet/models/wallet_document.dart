import '../../../support/enums/document_subtype.dart';
import '../../../support/enums/document_type.dart';

class WalletDocument {
  int id;
  int size;
  int? userId;
  bool canDoctorRemove;
  String link;
  String title;
  String? enterpriseId;
  DocumentType type;
  DocumentSubtype? subtype;

  WalletDocument.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        title = map['title'],
        link = map['url'],
        size = map['size'],
        userId = map['userId'],
        canDoctorRemove = map['canDoctorRemove'],
        enterpriseId = map['enterpriseId'].toString(),
        subtype = _verifySubtype(map['subtype']),
        type = DocumentType.values[map['type']];

  static DocumentSubtype? _verifySubtype(int? subtypeNumber) {
    if (subtypeNumber == 0) {
      return DocumentSubtype.statements;
    } else if (subtypeNumber == 1) {
      return DocumentSubtype.payslip;
    }
  }
}
