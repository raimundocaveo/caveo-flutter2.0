import 'tax.dart';
import 'total.dart';

enum MonthTaxesStatus { paid, partial, pending }

class MonthTaxes {
  Total total;
  Total totalPaid;
  List<Tax> taxes;
  Total totalPending;
  MonthTaxesStatus status;

  MonthTaxes.fromMap(Map<String, dynamic> map)
      : total = Total.fromMap(map['total']),
        totalPaid = Total.fromMap(map['total_paid']),
        status = MonthTaxesStatus.values[map['status']],
        totalPending = Total.fromMap(map['total_pending']),
        taxes = List.from(map['taxes'].map((tax) => Tax.fromMap(tax)));
}
