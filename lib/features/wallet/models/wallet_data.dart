// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'business_documents.dart';
import 'personal_documents.dart';

class WalletStruct {
  PersonalDocuments? personal;
  BusinessDocuments? business;
  int limitSizeDocument;

  WalletStruct.fromMap(Map<String, dynamic> map)
      : limitSizeDocument = map['limitSizeDocument'],
        personal = PersonalDocuments.fromMap(map['personal']),
        business = BusinessDocuments.fromMap(map['business']);
}
