class MonthlyInvoiceRange {
  final String firstDay;
  final String lastDay;

  MonthlyInvoiceRange({
    required this.firstDay,
    required this.lastDay,
  });

  Map<String, String> toMap() {
    return {
      'data_emissao_before': firstDay,
      'data_emissao_after': lastDay,
    };
  }
}
