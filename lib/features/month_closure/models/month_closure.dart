import '../../../models/tax.dart';

class MonthClosure {
  double availableBalance;
  Item debit;
  Item credit;

  MonthClosure.fromMap(Map<String, dynamic> map)
      : availableBalance = map['availableBalance'],
        debit = Item.fromMap(map['debit']),
        credit = Item.fromMap(map['credit']);
}

class Item {
  double total;
  List<Tax> list;
  double? dividends;

  Item.fromMap(Map<String, dynamic> map)
      : total = map['total'].toDouble(),
        dividends = map['profit'],
        list = List<Tax>.from(map['list'].map((tax) => Tax.fromMap(tax)));
}
