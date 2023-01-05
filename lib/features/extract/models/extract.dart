import '../../../models/transaction.dart';

class Extract {
  final String account;
  final String agency;
  final String codeBank;
  final String type;
  final double availableBalance;
  final List<Transaction> transactions;
  final List<Transaction> processing;

  Extract.initialValue()
      : type = '000',
        agency = '00000',
        codeBank = '0000',
        account = '00000',
        transactions = [],
        processing = [],
        availableBalance = 1000;

  Extract.fromMap(Map<String, dynamic> map)
      : account = map['account'],
        agency = map['agency'],
        codeBank = map['codeBank'],
        type = map['type'],
        availableBalance = map['availableBalance'].toDouble(),
        // processing = [],
        processing = [
          Transaction(type: 'expenses', value: -3123.4, date: '22/01/2022', title: 'Pagamento Banco Caveo'),
          Transaction(type: 'expenses', value: -123.4, date: '22/01/2022', title: 'Pagamento Banco Caveo')
        ],
        //   processing = List.from(map['processing'].map((transactions) => Transaction.fromMap(transactions))),
        transactions = List.from(map['transactions'].map((transactions) => Transaction.fromMap(transactions)));
}
