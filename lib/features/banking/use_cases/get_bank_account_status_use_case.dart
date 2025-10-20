import 'dart:async';

import 'package:dio/dio.dart';

import '../../../api/routes/banking_routes.dart';
import '../models/bank_info.dart';

enum BankAccountStatusEnum {
  pendingLegalVerification,
  pendingOcr,
  pendingContractSign,
  pendingFaceRecognition,
  pendingAccountOpening,
  pendingDocuments,
  pendingAccountOpeningConfirmation,
  pending,
  active,
  inactive,
  error,
  rejected,
  notFound,
  suspended,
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
      case 'pending_documents':
        return BankAccountStatusEnum.pendingDocuments;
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
  Future<BankAccountStatusEnum> getBankAccountStatus();
  Future<BankInfo?> getBankAccount();
  Future<num?> getAccountBalance();
}

class GetBankAccountStatusUseCase extends GetBankAccountStatusUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetBankAccountStatusUseCase({required this.routes});

  @override
  Future<BankAccountStatus> execute() async {
    final response = await routes.getBankAccountStatus();
    return BankAccountStatus.fromMap(response);
  }

  @override
  Future<BankAccountStatusEnum> getBankAccountStatus() async {
    try {
      final response = await routes.getBankAccountStatus();
      return BankAccountStatus.fromMap(response).status;
    } on DioException catch (_) {
      return BankAccountStatusEnum.notFound;
    } on Exception catch (_) {
      return BankAccountStatusEnum.notFound;
    }
  }

  @override
  Future<BankInfo?> getBankAccount() async {
    final status = await getBankAccountStatus();

    if (status != BankAccountStatusEnum.active) {
      return null;
    }

    final response = await routes.getBankDetails();

    return BankInfo.fromMap(response);
  }

  @override
  Future<num> getAccountBalance() async {
    final status = await getBankAccountStatus();

    if (status != BankAccountStatusEnum.active) {
      return 0;
    }

    final response = await routes.getBankDetails();

    return BankInfo.fromMap(response).balance;
  }

  bool isBankingAccountPendingBackOffice(BankAccountStatusEnum status) {
    final pendingStatuses = [
      BankAccountStatusEnum.pendingDocuments
    ];

    return pendingStatuses.contains(status);
  }

  bool isBankingAccountNotAvailable(BankAccountStatusEnum status) {
    final notAllowedStatuses = [
      BankAccountStatusEnum.notFound,
      BankAccountStatusEnum.error,
      BankAccountStatusEnum.inactive,
      BankAccountStatusEnum.suspended,
    ];

    return notAllowedStatuses.contains(status);
  }
}
