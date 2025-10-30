import 'dart:async';
import 'package:flutter/widgets.dart';
import '../../features/banking/models/taxes.dart';
import '../../models/tax.dart';
import '../../support/extensions/general_extensions.dart';
import '../setup/api_host.dart';
import '../setup/api_provider.dart';
import '../setup/endpoint.dart';

abstract class BankingRoutesProtocol {
  void getProvisionedTaxesTotal(
      {Success? success, Failure? failure, VoidCallback? onComplete});
  void getCurrentMonthTaxes(
      {Success? success,
      Failure? failure,
      TaxStatus? status,
      VoidCallback? onComplete});
  void getTaxesByStatus(
      {required TaxStatus status,
      Success? success,
      Failure? failure,
      VoidCallback? onComplete});
  FutureOr<num> getTaxesTotal();
  Future<Map<String, dynamic>> getTaxesByStatusAsync({required BankingTaxStatus status});
  Future<Map<String, dynamic>> getTaxes();
  Future<Map<String, dynamic>> getTaxesYearly({ required String year, required String month, required String status });
  Future<Map<String, dynamic>> getBankDetails();
  Future<dynamic> getBankAccountStatus();
  FutureOr<num> getPaidPaymentsSummary();
  Future<Map<String, dynamic>> getPaymentSummary();
  Future<dynamic> getStatements();
  Future<dynamic> payTaxes({
    required int taxId,
    required num paymentAmount,
    required String approverDocumentNumber,
  });
  Future<dynamic> confirm2faTaxesPayment({ required String code, required String paymentKey, required String accountId, required String billCode });
  Future<dynamic> confirm2faPixPayment(String accountKey, String pixTransferKey, String token);
  Future<dynamic> getTaxesById({required String id});
  Future<dynamic> getPixKey();
  Future<void> createOutgoingPix(String key);
  Future<dynamic> getPixKeyInfo(String pixKey, String documentNumber);
  Future<dynamic> getPixKeyOptions();
  Future<dynamic> transferPix(
    String requestControlKey,
    String pixTransferType,
    String targetPixKey,
    num transactionAmount,
    String endToEndId,
    String pixMessage,
    Map<String, dynamic> tfaInfo,
  );
  Future<void> reissueTaxes({List<int>? taxesIds});
  Future<void> sendFaceRecognitionKey(String faceRecognitionKey, String sessionId);
  Future<dynamic> sendFaceRecognitionKeyAuthorizedAccounts({
    required String faceRecognitionKey,
    required String sessionId,
    required String targetPixKey,
  });
  Future<Map<String, dynamic>> getTransactionsLimits();
  Future<dynamic> getMontlyInvoicesData();
  Future<dynamic> getStatementByTransactionKey({required String transactionKey});
  Future<dynamic> getPixKeyIsAuthorized({required String pixKey});
  Future<dynamic> getKycProcessStatus({required String id});
  Future<dynamic> payMultipleTaxes({
    required List<int> taxIds,
  });
  Future<dynamic> getPaidYearlyTaxes({ required String paymentDate });
  Future<dynamic> getPaidTaxesMontly();
  Future<dynamic> getPixClaimStatus();
  Future<dynamic> startCnpjPixClaim({ required String pixCnpjKey });
  Future<dynamic> getUnsignedTerms();
  Future<dynamic> getAutomaticPaymentStatus();
  Future<dynamic> setAutomaticPaymentStatus({required bool automaticPayment});
  Future<dynamic> updateTaxStatus({
    required double taxId,
  });
  Future<dynamic> getMonthlyBilling({
    required String enterpriseId,
    required String date,
  });
}

class BankingRoutes extends BankingRoutesProtocol {
  final ApiProvider _provider = ApiProvider();

  @override
  void getProvisionedTaxesTotal(
      {Success? success, Failure? failure, VoidCallback? onComplete}) {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/banco/next-month-provisioned',
      method: Method.get,
    );

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }

  @override
  void getCurrentMonthTaxes(
      {Success? success,
      Failure? failure,
      TaxStatus? status,
      VoidCallback? onComplete}) {
    final endpoint = Endpoint(
        version: 'v4',
        path: '/taxas/status-mes',
        method: Method.get,
        queryParameters: {
          'status': status.isNotNull() ? getStatusText(status) : null
        });

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }

  @override
  void getTaxesByStatus(
      {required TaxStatus status,
      Success? success,
      Failure? failure,
      VoidCallback? onComplete}) {
    final endpoint = Endpoint(
        version: 'v4',
        path: '/taxas/status',
        method: Method.get,
        queryParameters: {
          'status': status.isNotNull() ? getStatusText(status) : null
        });

    _provider.request(
        endpoint: endpoint,
        success: success,
        failure: failure,
        onComplete: onComplete);
  }

  @override
  Future<Map<String, dynamic>> getBankDetails() async {
    final endpoint = Endpoint(
        path: '${ApiHost.bankingAccountsBaseURL}/accounts/me',
        method: Method.get,
        external: true);

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getBankAccountStatus() async {
    final endpoint = Endpoint(
      path: '${ApiHost.bankingAccountsBaseURL}/accounts/status',
      method: Method.get,
      external: true,
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getPixClaimStatus() async {
    final endpoint = Endpoint(
      path: '${ApiHost.bankingAccountsBaseURL}/accounts/pix-claim-status',
      method: Method.get,
      external: true,
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<Map<String, dynamic>> getTaxesByStatusAsync({required BankingTaxStatus status}) async {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/taxas/status',
      method: Method.get,
      queryParameters: {
        'status': status.isNotNull() ? getBankingStatusText(status) : null
      },
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<Map<String, dynamic>> getTaxes() async {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/taxas',
      method: Method.get,
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<Map<String, dynamic>> getTaxesYearly({ required String year, required String month, required String status }) async {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/taxas/yearly/PAGO',
      method: Method.get,
      queryParameters: {
        'year': year,
        'month': month,
      },
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  FutureOr<num> getTaxesTotal() async {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/banco/current-month-taxes-total',
      method: Method.get,
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  FutureOr<num> getPaidPaymentsSummary() async {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/banco/current-month-payments-summary',
      method: Method.get,
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<Map<String, dynamic>> getPaymentSummary() async {
    final endpoint = Endpoint(
      version: 'v4',
      path: '/banco/payment-summary',
      method: Method.get,
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> updateTaxStatus({required double taxId}) async {
    final endpoint = Endpoint(
      path: '${ApiHost.painelAdminApiBaseUrl}/tributos/taxes/paid',
      method: Method.post,
      external: true,
      data: {
        'taxId': taxId,
      },
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getMonthlyBilling({
    required String enterpriseId,
    required String date,
  }) async {
    final endpoint = Endpoint(
      path:
          '${ApiHost.painelAdminApiBaseUrl}/enterprise/$enterpriseId/billing/$date',
      method: Method.get,
      external: true,
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getStatements() async {
    final endpoint = Endpoint(
      path: '${ApiHost.bankingAccountsBaseURL}/accounts/me/transactions',
      method: Method.get,
      external: true,    
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> payTaxes({
    required taxId,
    required paymentAmount,
    required approverDocumentNumber,
  }) async {
    final endpoint = Endpoint(
      external: true,
      path: '${ApiHost.bankingTransfesBaseURL}/payments/collection_slip',
      method: Method.post,
      data: {
        'taxId': taxId,
        'paymentAmount': paymentAmount,
      },
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> confirm2faTaxesPayment({ required String code, required String paymentKey, required String accountId, required String billCode }) async {
    final endpoint = Endpoint(
      path: '${ApiHost.bankingTransfesBaseURL}/payments/collection_slip/$paymentKey/validate_token',
      method: Method.patch,
      external: true,
      data: {'token': code, 'account_id': accountId, 'digitable_line': billCode },
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getTaxesById({required String id}) async {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/tributos/$id',
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getPixKey() async {
    final endpoint = Endpoint(
      method: Method.get,
      path: '${ApiHost.bankingAccountsBaseURL}/accounts/outgoing_pix_key',
      external: true
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> createOutgoingPix(String key) async {
    final endpoint = Endpoint(
      method: Method.post,
      path: '${ApiHost.bankingAccountsBaseURL}/accounts/outgoing_pix_key',
      external: true,
      data: {'outgoing_pix_key': key}
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }  

  @override
  Future<dynamic> getPixKeyInfo(String pixKey, String documentNumber) async {
    final endpoint = Endpoint(
      method: Method.get,
      path: '${ApiHost.bankingTransfesBaseURL}/transfers/consult_pix_key/$pixKey',
      external: true,
      queryParameters: {'document_number': documentNumber},
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getPixKeyOptions() async {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v4',
      path: '/banco/pix-key/options',
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> transferPix(
    String requestControlKey,
    String pixTransferType,
    String targetPixKey,
    num transactionAmount,
    String endToEndId,
    String pixMessage,
    Map<String, dynamic> tfaInfo,
  ) async {
    final endpoint = Endpoint(
      method: Method.post,
      path: '${ApiHost.bankingTransfesBaseURL}/transfers/pix_transfer',
      external: true,
      data: {
        'request_control_key': requestControlKey,
        'pix_transfer_type': pixTransferType,
        'target_pix_key': targetPixKey,
        'transaction_amount': transactionAmount,
        'end_to_end_id': endToEndId,
        'pix_message': pixMessage,
        'tfa_info': {
          'approver_document_number': tfaInfo['approver_document_number'],
          'contact_type': 'email',
        },
      },
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> confirm2faPixPayment(String accountKey, String pixTransferKey, String token) async {
    final endpoint = Endpoint(
      method: Method.put,
      path: '${ApiHost.bankingTransfesBaseURL}/transfers/pix_transfer/2fa',
      external: true,
      data: {
        'token': token,
        'account_key': accountKey,
        'pix_transfer_key': pixTransferKey,
      },
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<void> reissueTaxes({List<int>? taxesIds}) async {
    final endpoint = Endpoint(
      method: Method.post,
      version: 'v3',
      path: '/tributos/segunda-via',
      data: {'taxesIds': taxesIds},
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<void> sendFaceRecognitionKey(String faceRecognitionKey, String sessionId) async {
    final endpoint = Endpoint(
      method: Method.post,
      external: true,
      path: '${ApiHost.bankingAccountsBaseURL}/accounts/face-recognition',
      data: {'image_ocr_key': faceRecognitionKey, 'session_id': sessionId},
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> sendFaceRecognitionKeyAuthorizedAccounts({
    required String faceRecognitionKey,
    required String sessionId,
    required String targetPixKey,
  }) async {
    final endpoint = Endpoint(
      method: Method.post,
      external: true,
      path: '${ApiHost.bankingAccountsBaseURL}/accounts/authorized-accounts/face-recognition',
      data: {
        'image_ocr_key': faceRecognitionKey, 
        'session_id': sessionId,
        'target_pix_key': targetPixKey,
      },
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<Map<String, dynamic>> getTransactionsLimits() async {
    final endpoint = Endpoint(
      method: Method.get,
      external: true,
      path: '${ApiHost.bankingAccountsBaseURL}/accounts/me/transactions/limits',
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<Map<String, dynamic>> getMontlyInvoicesData() async {
    final endpoint = Endpoint(
      method: Method.get,
      version: 'v3',
      path: '/fatura/por-mes',
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }



  @override
  Future<dynamic> getStatementByTransactionKey({required String transactionKey}) async {
    final endpoint = Endpoint(
      path: '${ApiHost.bankingAccountsBaseURL}/accounts/me/transactions/$transactionKey/',
      method: Method.get,
      external: true,
      queryParameters: {'id': transactionKey}
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getPixKeyIsAuthorized({required String pixKey}) async {
    final endpoint = Endpoint(
      method: Method.post,
      path: '${ApiHost.bankingAccountsBaseURL}/accounts/authorized-accounts/check',
      external: true,
      data: {'pix_key': pixKey}
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getKycProcessStatus({required String id}) async {
    final endpoint = Endpoint(
      method: Method.get,
      path: '${ApiHost.bankingAccountsBaseURL}/accounts/kycProcess/$id/',
      external: true,
      queryParameters: {'id': id}
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> payMultipleTaxes({
    required taxIds,
  }) async {
    final endpoint = Endpoint(
      external: true,
      path: '${ApiHost.bankingTransfesBaseURL}/payments/collection_slip/multiple',
      method: Method.post,
      data: {
        'tax_ids': taxIds,
      },
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getPaidYearlyTaxes({ required String paymentDate }) async {
    final endpoint = Endpoint(
      external: true,
      path: '${ApiHost.painelAdminApiBaseUrl}/banco/tributos/pagos-anual',
      method: Method.get,
      queryParameters: {'paymentDate': paymentDate},
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getPaidTaxesMontly() async {
    final endpoint = Endpoint(
      external: true,
      path: '${ApiHost.painelAdminApiBaseUrl}/banco/tributos/pagos-mensal',
      method: Method.get,
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }
  
  @override
  Future<dynamic> startCnpjPixClaim({ required String pixCnpjKey }) async {
    final endpoint = Endpoint(
      method: Method.post,
      path: '${ApiHost.bankingAccountsBaseURL}/accounts/claim-pix-key',
      external: true,
      data: {
        'pix_key': pixCnpjKey,
        'pix_key_type': 'cnpj',
      }
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getUnsignedTerms() async {
    final endpoint = Endpoint(
      method: Method.get,
      path: '${ApiHost.painelAdminApiBaseUrl}/unsigned-terms',
      external: true,
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> getAutomaticPaymentStatus() async {
    final endpoint = Endpoint(
      method: Method.get,
      path: '${ApiHost.bankingAccountsBaseURL}/accounts/get-configs',
      external: true,
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }

  @override
  Future<dynamic> setAutomaticPaymentStatus(
      {required bool automaticPayment}) async {
    final endpoint = Endpoint(
      method: Method.patch,
      path: '${ApiHost.bankingAccountsBaseURL}/accounts/update-configs',
      external: true,
      data: {'automatic_payment': automaticPayment},
    );

    return await _provider.requestAsync(endpoint: endpoint);
  }
}
