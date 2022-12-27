import '../../../models/transaction.dart';

class Extract {
  final String account;
  final String agency;
  final String codeBank;
  final String type;
  final double availableBalance;
  final List<Transaction> transactions;

  Extract({
    required this.account,
    required this.agency,
    required this.codeBank,
    required this.type,
    required this.availableBalance,
    required this.transactions,
  });

  Extract.fromMap(Map<String, dynamic> map)
      : account = map['account'],
        agency = map['agency'],
        codeBank = map['codeBank'],
        type = map['type'],
        availableBalance = map['availableBalance'].toDouble(),
        transactions = List.from(map['transactions'].map((transactions) => Transaction.fromMap(transactions)));
}
