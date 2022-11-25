import 'revenue.dart';
import 'taxes_report.dart';

class MonthlyReport {
  String year;
  String month;
  Revenue revenue;
  double dividends;
  double proLabore;
  TaxesReport taxes;
  double totalLiquid;
  double totalExpenses;

  MonthlyReport.mock()
      : year = '2022',
        month = '11',
        dividends = 0.0,
        proLabore = 0.0,
        totalLiquid = 0.0,
        totalExpenses = 0.0,
        revenue = Revenue(0.0, []),
        taxes = TaxesReport(0.0, []);

  MonthlyReport.fromMap(Map<String, dynamic> map)
      : year = map['year'],
        month = map['month'],
        dividends = map['dividends'].toDouble(),
        proLabore = map['proLabore'].toDouble(),
        totalLiquid = map['totalLiquid'].toDouble(),
        totalExpenses = map['totalExpenses'].toDouble(),
        revenue = Revenue.fromMap(map['revenue']),
        taxes = TaxesReport.fromMap(map['taxes']);
}
