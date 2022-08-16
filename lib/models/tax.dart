import 'total.dart';

enum TaxStatus { paid, pending }

class Tax {
  Total total;
  String date;
  String title;
  TaxStatus status;

  Tax.fromMap(Map<String, dynamic> map)
      : date = map['date'],
        title = map['title'],
        total = Total.fromMap(map['total']),
        status = TaxStatus.values[map['date']];
}
