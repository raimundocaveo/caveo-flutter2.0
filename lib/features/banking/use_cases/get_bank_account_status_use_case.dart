import 'dart:async';

import '../../../api/routes/banking_routes.dart';

enum BankAccountStatusEnum { 
  pendingLegalVerification, 
  pendingOcr, 
  pendingFaceRecognition, 
  pendingAccountOpening, 
  pending, 
  active, 
  inactive, 
  error, 
  rejected 
}

class BankAccountStatus {
  final String status;

  BankAccountStatus({ required this.status });

  factory BankAccountStatus.fromMap(Map<String, dynamic> map) {
    return BankAccountStatus(
      status: map['status'],
    );
  }
}

abstract class GetBankAccountStatusUseCaseProtocol {
  Future<BankAccountStatus> execute();
}

class GetBankAccountStatusUseCase extends GetBankAccountStatusUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetBankAccountStatusUseCase({required this.routes});

  @override
  Future<BankAccountStatus> execute() async {
    final response = await routes.getBankAccountStatus();
    return BankAccountStatus.fromMap(response);
  }
}
