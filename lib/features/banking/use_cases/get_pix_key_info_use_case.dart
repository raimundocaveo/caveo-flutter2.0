import 'dart:async';

import '../../../api/routes/banking_routes.dart';

class GetPixKeyInfoResponse {
  final String? bankCode;
  final String? endToEndId;
  final String? financialInstitution;
  final bool? isPixKeyOwner;
  final String? ispb;
  final String? ownerMaskedDocumentNumber;
  final String? ownerName;
  final String? ownerPersonType;
  final String? ownerTradingName;
  final String? pixKey;

  GetPixKeyInfoResponse({
    this.bankCode,
    this.endToEndId,
    this.financialInstitution,
    this.isPixKeyOwner,
    this.ispb,
    this.ownerMaskedDocumentNumber,
    this.ownerName,
    this.ownerPersonType,
    this.ownerTradingName,
    this.pixKey,
  });

  factory GetPixKeyInfoResponse.fromJson(Map<String, dynamic> json) {
    return GetPixKeyInfoResponse(
      bankCode: json['bank_code'], // Map snake_case to camelCase
      endToEndId: json['end_to_end_id'],
      financialInstitution: json['financial_institution'],
      isPixKeyOwner: json['is_pix_key_owner'],
      ispb: json['ispb'],
      ownerMaskedDocumentNumber: json['owner_masked_document_number'],
      ownerName: json['owner_name'],
      ownerPersonType: json['owner_person_type'],
      ownerTradingName: json['owner_trading_name'],
      pixKey: json['pix_key'],
    );
  }
}

abstract class GetPixKeyInfoUseCaseProtocol {
  Future<GetPixKeyInfoResponse> execute(String pixKey, String documentNumber);
}

class GetPixKeyInfoUseCase extends GetPixKeyInfoUseCaseProtocol {
  final BankingRoutesProtocol routes;

  GetPixKeyInfoUseCase({required this.routes});

  @override
  Future<GetPixKeyInfoResponse> execute(
      String pixKey, String documentNumber) async {
    final response = await routes.getPixKeyInfo(pixKey, documentNumber);
    return GetPixKeyInfoResponse.fromJson(response);
  }
}
