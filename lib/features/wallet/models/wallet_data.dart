import 'business_documents.dart';
import 'personal_documents.dart';

class WalletStruct {
  PersonalDocuments? personal;
  BusinessDocuments? business;
  int limitSizeDocument;
  bool hasEnablePayslip;

  WalletStruct.fromMap(Map<String, dynamic> map)
      : limitSizeDocument = map['limitSizeDocument'],
        hasEnablePayslip = map['canSendRpaHolerite'],
        personal = PersonalDocuments.fromMap(map['personal']),
        business = BusinessDocuments.fromMap(map['business']);
}
