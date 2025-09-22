class MonthlyInvoice {
  final int month;
  final int year;
  final int amountInvoice;
  final int amountServices;
  final double totalInvoices;

  MonthlyInvoice.fromMap(Map<String, dynamic> map)
      : month = map['mes'],
        year = map['ano'],
        amountInvoice = map['total'],
        amountServices = map['qtde_servico'],
        totalInvoices = map['valor'].toDouble();
}
