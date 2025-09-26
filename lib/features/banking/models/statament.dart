class SourceAccount {
  final String accountBranch;
  final String accountDigit;
  final String accountNumber;
  final String accountType;
  final String accountTypeStr;
  final String financialInstitutionName;
  final String ownerDocumentNumber;
  final String ownerName;

  SourceAccount({
    required this.accountBranch,
    required this.accountDigit,
    required this.accountNumber,
    required this.accountType,
    required this.accountTypeStr,
    required this.financialInstitutionName,
    required this.ownerDocumentNumber,
    required this.ownerName,
  });

  // Factory to parse the JSON map into a SourceAccount object
  factory SourceAccount.fromMap(Map<String, dynamic> map) {
    return SourceAccount(
      accountBranch: map['account_branch'] ?? '',
      accountDigit: map['account_digit'] ?? '',
      accountNumber: map['account_number'] ?? '',
      accountType: map['account_type'] ?? '',
      accountTypeStr: map['account_type_str'] ?? '',
      financialInstitutionName: map['financial_institution_name'] ?? '',
      ownerDocumentNumber: map['owner_document_number'] ?? '',
      ownerName: map['owner_name'] ?? '',
    );
  }

  // Convert SourceAccount to Map
  Map<String, dynamic> toMap() {
    return {
      'account_branch': accountBranch,
      'account_digit': accountDigit,
      'account_number': accountNumber,
      'account_type': accountType,
      'account_type_str': accountTypeStr,
      'financial_institution_name': financialInstitutionName,
      'owner_document_number': ownerDocumentNumber,
      'owner_name': ownerName,
    };
  }
}

class TargetAccount {
  final String accountBranch;
  final String accountDigit;
  final String accountNumber;
  final String financialInstitutionName;
  final String ownerDocumentNumber;
  final String ownerName;

  TargetAccount({
    required this.accountBranch,
    required this.accountDigit,
    required this.accountNumber,
    required this.financialInstitutionName,
    required this.ownerDocumentNumber,
    required this.ownerName,
  });

  // Factory to parse the JSON map into a TargetAccount object
  factory TargetAccount.fromMap(Map<String, dynamic> map) {
    return TargetAccount(
      accountBranch: map['account_branch'] ?? '',
      accountDigit: map['account_digit'] ?? '',
      accountNumber: map['account_number'] ?? '',
      financialInstitutionName: map['financial_institution_name'] ?? '',
      ownerDocumentNumber: map['owner_document_number'] ?? '',
      ownerName: map['owner_name'] ?? '',
    );
  }

  // Convert TargetAccount to Map
  Map<String, dynamic> toMap() {
    return {
      'account_branch': accountBranch,
      'account_digit': accountDigit,
      'account_number': accountNumber,
      'financial_institution_name': financialInstitutionName,
      'owner_document_number': ownerDocumentNumber,
      'owner_name': ownerName,
    };
  }
}

abstract class BaseTransaction {
  final String transactionKey;
  final String sourceSubtype;
  final String sourceSubtypeTranslationPtBr;
  final DateTime transactedAt;
  final DateTime transactedAtBr;
  final num transactionAmount;
  final SourceAccount sourceAccount;

  BaseTransaction({
    required this.transactionKey,
    required this.sourceSubtype,
    required this.sourceSubtypeTranslationPtBr,
    required this.transactedAt,
    required this.transactedAtBr,
    required this.transactionAmount,
    required this.sourceAccount,
  });

  // Factory to determine the type of transaction
  factory BaseTransaction.fromMap(Map<String, dynamic> map) {
    if (map.containsKey('bank_slip')) {
      return PayTaxes.fromMap(map);
    } else {
      return Statement.fromMap(map);
    }
  }
}

class Statement extends BaseTransaction {
  final String pixMessage;
  final String pixTransferType;
  final String endToEndId;
  final SourceAccount sourceAccounts;
  final TargetAccount targetAccount;

  Statement({
    required String transactionKey,
    required String sourceSubtype,
    required String sourceSubtypeTranslationPtBr,
    required DateTime transactedAt,
    required DateTime transactedAtBr,
    required num transactionAmount,
    required this.pixMessage,
    required this.pixTransferType,
    required this.endToEndId,
    required this.sourceAccounts,
    required this.targetAccount,
  }) : super(
          transactionKey: transactionKey,
          sourceSubtype: sourceSubtype,
          sourceSubtypeTranslationPtBr: sourceSubtypeTranslationPtBr,
          transactedAt: transactedAt,
          transactedAtBr: transactedAtBr,
          transactionAmount: transactionAmount,
          sourceAccount: sourceAccounts,
        );

  factory Statement.fromMap(Map<String, dynamic> map) {
    return Statement(
      transactionKey: map['transaction_key'] ?? '',
      sourceSubtype: map['source_subtype'] ?? '',
      sourceSubtypeTranslationPtBr: map['source_subtype_translation_ptbr'] ?? '',
      transactedAt: DateTime.parse(map['transacted_at']),
      transactedAtBr: DateTime.parse(map['transacted_at_br']),
      transactionAmount: map['transaction_amount'] ?? 0,
      pixMessage: map['pix_message'] ?? '',
      pixTransferType: map['pix_transfer_type'] ?? '',
      endToEndId: map['end_to_end_id'] ?? '',
      sourceAccounts: SourceAccount.fromMap(map['source_account'] ?? {}),
      targetAccount: TargetAccount.fromMap(map['target_account'] ?? {}),
    );
  }
}

class PayTaxes extends BaseTransaction {
  final BankSlip bankSlip;

  PayTaxes({
    required String transactionKey,
    required String sourceSubtype,
    required String sourceSubtypeTranslationPtBr,
    required DateTime transactedAt,
    required DateTime transactedAtBr,
    required num transactionAmount,
    required SourceAccount sourceAccount,
    required this.bankSlip,
  }) : super(
          transactionKey: transactionKey,
          sourceSubtype: sourceSubtype,
          sourceSubtypeTranslationPtBr: sourceSubtypeTranslationPtBr,
          transactedAt: transactedAt,
          transactedAtBr: transactedAtBr,
          transactionAmount: transactionAmount,
          sourceAccount: sourceAccount,
        );

  factory PayTaxes.fromMap(Map<String, dynamic> map) {
    return PayTaxes(
      transactionKey: map['transaction_key'] ?? '',
      sourceSubtype: map['source_subtype'] ?? '',
      sourceSubtypeTranslationPtBr: map['source_subtype_translation_ptbr'] ?? '',
      transactedAt: DateTime.parse(map['transacted_at']),
      transactedAtBr: DateTime.parse(map['transacted_at_br']),
      transactionAmount: map['transaction_amount'] ?? 0,
      sourceAccount: SourceAccount.fromMap(map['source_account'] ?? {}),
      bankSlip: BankSlip.fromMap(map['bank_slip'] ?? {}),
    );
  }
}

class BankSlip {
  final Beneficiary beneficiary;
  final Payer payer;
  final String digitableLine;
  final String paymentDate;
  final String paymentKey;
  final TaxCollectionInfo taxCollectionInfo;

  BankSlip({
    required this.beneficiary,
    required this.payer,
    required this.digitableLine,
    required this.paymentDate,
    required this.paymentKey,
    required this.taxCollectionInfo,
  });

  factory BankSlip.fromMap(Map<String, dynamic> map) {
    return BankSlip(
      beneficiary: Beneficiary.fromMap(map['beneficiary'] ?? {}),
      payer: Payer.fromMap(map['payer'] ?? {}),
      digitableLine: map['digitable_line'] ?? '',
      paymentDate: map['payment_date'] ?? '',
      paymentKey: map['payment_key'] ?? '',
      taxCollectionInfo: TaxCollectionInfo.fromMap(map['tax_collection_info'] ?? {}),
    );
  }
}

class Beneficiary {
  final String documentNumber;
  final String name;

  Beneficiary({
    required this.documentNumber,
    required this.name,
  });

  factory Beneficiary.fromMap(Map<String, dynamic> map) {
    return Beneficiary(
      documentNumber: map['document_number'] ?? '',
      name: map['name'] ?? '',
    );
  }
}

class Payer {
  final String documentNumber;
  final String name;

  Payer({
    required this.documentNumber,
    required this.name,
  });

  factory Payer.fromMap(Map<String, dynamic> map) {
    return Payer(
      documentNumber: map['document_number'] ?? '',
      name: map['name'] ?? '',
    );
  }
}

class TaxCollectionInfo {
  final String barcode;
  final String nsuCode;
  final String status;

  TaxCollectionInfo({
    required this.barcode,
    required this.nsuCode,
    required this.status,
  });

  factory TaxCollectionInfo.fromMap(Map<String, dynamic> map) {
    return TaxCollectionInfo(
      barcode: map['barcode'] ?? '',
      nsuCode: map['nsu_code'] ?? '',
      status: map['status'] ?? '',
    );
  }
}
