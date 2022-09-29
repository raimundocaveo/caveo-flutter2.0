class BillingChart {
  double amount;
  int status;

  BillingChart.fromMap(Map<String, dynamic> map)
      : amount = map['amount'].toDouble(),
        status = map['status'];
}
