import '../../../models/tax.dart';

class MonthClosure {
  double availableBalance;
  Item debit;
  Item credit;

  MonthClosure.fromMap(Map<String, dynamic> map)
      : availableBalance = (map['availableBalance'] ?? 0).toDouble(),
        debit = Item.fromMap(map['debit']),
        credit = Item.fromMap(map['credit']);
}

class Item {
  double rate;
  double total;
  List<Tax> list;
  double dividends;

  Item.fromMap(Map<String, dynamic> map)
      : total = (map['total'] ?? 0).toDouble(),
        rate = (map['rate'] ?? 0).toDouble(),
        dividends = (map['profit'] ?? 0).toDouble(),
        list = List<Tax>.from(map['list'].map((tax) => Tax.fromMap(tax)));
}
