import 'wallet_document.dart';

class WalletData {
  List<WalletDocument> personalDocuments;
  List<WalletDocument> companyDocuments;
  int? currentSize;

  WalletData.fromMap(Map<String, dynamic> map)
      : currentSize = map['currentSize'],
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
