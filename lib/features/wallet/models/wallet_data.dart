import 'wallet_document.dart';

class WalletData {
  List<WalletDocument> personalDocuments;
  List<WalletDocument> companyDocuments;
  int limitSizeDocument;

  WalletData.fromMap(Map<String, dynamic> map)
      : limitSizeDocument = map['limitSizeDocument'],
        personalDocuments = List<WalletDocument>.from(
          map['personal'].map(
            (document) => WalletDocument.fromMap(document),
          ),
        ),
        companyDocuments = List<WalletDocument>.from(
          map['business'].map(
            (document) => WalletDocument.fromMap(document),
          ),
        );
}
