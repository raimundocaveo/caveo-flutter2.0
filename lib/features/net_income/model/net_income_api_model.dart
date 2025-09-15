class NetIncomeApiModel {
  final double value;
  final double prolabore;
  final double das;
  final double inss;
  final double irrf;
  final double totalTaxes;
  final double taxPercentage;
  final double netIncome;

  NetIncomeApiModel({
    required this.value,
    required this.prolabore,
    required this.das,
    required this.inss,
    required this.irrf,
    required this.totalTaxes,
    required this.taxPercentage,
    required this.netIncome,
  });

  static double parseDouble(dynamic value) {
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value.toString()) ?? 0.0;
    return 0.0;
  }

  factory NetIncomeApiModel.fromJson(Map<String, dynamic> json) {
    return NetIncomeApiModel(
      value: NetIncomeApiModel.parseDouble(json['value']),
      prolabore: NetIncomeApiModel.parseDouble(json['prolabore']),
      das: NetIncomeApiModel.parseDouble(json['das']),
      inss: NetIncomeApiModel.parseDouble(json['inss']),
      irrf: NetIncomeApiModel.parseDouble(json['irrf']),
      totalTaxes: NetIncomeApiModel.parseDouble(json['totalTaxes']),
      taxPercentage: NetIncomeApiModel.parseDouble(json['taxPercentage']),
      netIncome: NetIncomeApiModel.parseDouble(json['netIncome']),
    );
  }
}
