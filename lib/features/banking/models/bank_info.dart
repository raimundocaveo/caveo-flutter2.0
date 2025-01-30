class BankInfo {
  final String accountBranch;
  final String accountDigit;
  final String accountNumber;
  final num balance;
  final String accountStatus;
  final DateTime createdAt;
  final String ownerDocumentNumber;
  final String accountKey;
  final String accountPixKey;

  BankInfo({
    required this.accountBranch,
    required this.accountDigit,
    required this.accountNumber,
    required this.balance,
    required this.accountStatus,
    required this.createdAt,
    required this.ownerDocumentNumber,
    required this.accountKey,
    required this.accountPixKey,
  });

  factory BankInfo.fromMap(Map<String, dynamic> map) {
    return BankInfo(
      accountBranch: map['account_branch'] ?? '',
      accountDigit: map['account_digit'] ?? '',
      accountNumber: map['account_number'] ?? '',
      balance: map['balance'] ?? 0.0,
      accountStatus: map['account_status'] ?? 'unknown',
      createdAt: map['created_at'] != null
          ? DateTime.parse(map['created_at'])
          : DateTime.now(),
      ownerDocumentNumber: map['owner_document_number'] ?? '',
      accountKey: map['account_key'] ?? '',
      accountPixKey: map['account_pix_key'] ?? '',
    );
  }
}
