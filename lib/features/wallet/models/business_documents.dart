import 'wallet_document.dart';

class BusinessDocuments {
  List<WalletDocument> documents;
  List<WalletDocument> statements;

  BusinessDocuments.fromMap(Map<String, dynamic> map)
      : documents = List<WalletDocument>.from(
          map['documents'].map(
            (document) => WalletDocument.fromMap(document),
          ),
        ),
        statements = List<WalletDocument>.from(
          map['statements'].map(
            (document) => WalletDocument.fromMap(document),
          ),
        );
}
