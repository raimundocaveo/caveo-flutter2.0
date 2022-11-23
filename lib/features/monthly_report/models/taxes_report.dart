import 'description_report.dart';

class TaxesReport {
  final double total;
  final List<DescriptionReport> types;

  TaxesReport(this.total, this.types);

  TaxesReport.fromMap(Map<String, dynamic> map)
      : total = map['total'].toDouble(),
        types = List<DescriptionReport>.from(map['types'].map((type) => DescriptionReport.fromMap(type)));
}
