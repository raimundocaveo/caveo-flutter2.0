import 'dart:async';

import '../../../api/routes/banking_routes.dart';

enum BankAccountStatusEnum {
  pendingLegalVerification,
  pendingOcr,
  pendingContractSign,
  pendingFaceRecognition,
  pendingAccountOpening,
  pendingAccountOpeningConfirmation,
  pending,
  active,
  inactive,
  error,
  rejected,
  notFound,
}

class BankAccountStatus {
  final BankAccountStatusEnum status;

  BankAccountStatus({required this.status});

  factory BankAccountStatus.fromMap(Map<String, dynamic> map) {
    return BankAccountStatus(
      status: _parseStatus(map['status']),
    );
  }

  static BankAccountStatusEnum _parseStatus(String? status) {
    switch (status) {
      case 'pending_contract_sign':
        return BankAccountStatusEnum.pendingContractSign;
      case 'pending_legal_verification':
        return BankAccountStatusEnum.pendingLegalVerification;
      case 'pending_ocr':
        return BankAccountStatusEnum.pendingOcr;
      case 'pending_face_recognition':
        return BankAccountStatusEnum.pendingFaceRecognition;
      case 'pending_account_opening':
        return BankAccountStatusEnum.pendingAccountOpening;
      case 'pending_account_opening_confirmation':
        return BankAccountStatusEnum.pendingAccountOpeningConfirmation;
      case 'pending':
        return BankAccountStatusEnum.pending;
      case 'active':
        return BankAccountStatusEnum.active;
      case 'inactive':
        return BankAccountStatusEnum.inactive;
      case 'error':
        return BankAccountStatusEnum.error;
      case 'rejected':
        return BankAccountStatusEnum.rejected;
      case 'not_found':
        return BankAccountStatusEnum.notFound;
      default:
        throw ArgumentError('Invalid status: $status');
    }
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
