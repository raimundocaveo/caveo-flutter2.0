class DateRange {
  final String firstDay;
  final String lastDay;

  DateRange({
    required this.firstDay,
    required this.lastDay,
  });

  Map<String, String> asInvoiceParams() {
    return {
      'data_emissao_before': firstDay,
      'data_emissao_after': lastDay,
    };
  }

  Map<String, String> asServiceParams() {
    return {
      'invoiceFinished': '-1',
      'dateStart': firstDay,
      'dateEnd': lastDay,
    };
  }
}
