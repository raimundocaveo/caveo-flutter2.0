class BankData {
  final int id;
  final int? userId;
  final String bankName;
  final String bankCode;
  final String agencyNumber;
  final String accountNumber;
  final String? accountType;
  final String? createdAt;
  final String? updatedAt;

  BankData({
    required this.id,
    required this.bankName,
    required this.bankCode,
    required this.agencyNumber,
    required this.accountNumber,
    this.userId,
    this.createdAt,
    this.updatedAt,
    this.accountType,
  });

  BankData.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        bankName = map['bank'],
        bankCode = map['bankCode'],
        agencyNumber = map['agency'],
        accountNumber = map['account'],
        accountType = map['accountType'],
        userId = map['userId'],
        createdAt = map['createdAt'],
        updatedAt = map['updatedAt'];

  Map<String, dynamic> toMap() {
    return {
      'bank': bankName,
      'bankCode': bankCode,
      'agency': agencyNumber,
      'account': accountNumber,
      'accountType': accountType
    };
  }
}
