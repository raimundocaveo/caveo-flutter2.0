import 'wallet_document.dart';

class PersonalDocuments {
  List<WalletDocument> documents;
  List<WalletDocument>? payslip;

  PersonalDocuments.fromMap(Map<String, dynamic> map)
      : documents = List<WalletDocument>.from(
          map['documents'].map(
            (document) => WalletDocument.fromMap(document),
          ),
        );
}
