import 'revenue.dart';
import 'taxes_report.dart';

class MonthlyReport {
  final String year;
  final String month;
  final Revenue revenue;
  final double dividends;
  final double proLabore;
  final TaxesReport taxes;
  final double totalLiquid;
  final double totalExpenses;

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
