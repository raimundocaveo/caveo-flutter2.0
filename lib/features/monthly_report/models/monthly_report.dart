import 'revenue.dart';
import 'taxes_report.dart';

class MonthlyReport {
  String year;
  String month;
  Revenue revenue;
  double? amount;
  TaxesReport taxes;
  double totalLiquid;
  double totalExpenses;

  //TODO : Remove when we have a client criterion
  MonthlyReport.mock()
      : year = '2022',
        month = '11',
        totalLiquid = 400.0,
        totalExpenses = 0.0,
        amount = 0,
        revenue = Revenue(0.0, []),
        taxes = TaxesReport(0.0, []);

  MonthlyReport.fromMap(Map<String, dynamic> map)
      : year = map['year'],
        month = map['month'],
        amount = map['totalReceived'].toDouble(),
        totalLiquid = map['totalLiquid'].toDouble(),
        totalExpenses = map['totalExpenses'].toDouble(),
        revenue = Revenue.fromMap(map['revenue']),
        taxes = TaxesReport.fromMap(map['taxes']);
}
