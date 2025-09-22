class ProvisionedInvoiceTributes {
  late double inss;
  late double irrf;
  late double das;
  late double total;

  ProvisionedInvoiceTributes({
    required this.inss,
    required this.irrf,
    required this.das,
    required this.total,
  });

  ProvisionedInvoiceTributes.fromMap(Map<String, dynamic> json) {
    inss = double.tryParse(json['inss'].toString())!;
    irrf = double.tryParse(json['irrf'].toString())!;
    das = double.tryParse(json['das'].toString())!;
    total = double.tryParse(json['total'].toString())!;
  }
}
