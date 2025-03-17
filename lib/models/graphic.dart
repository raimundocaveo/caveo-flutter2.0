enum BillingStatus {
  notBilled,
  solicited,
  billed,
  balance,
}

class BillingChart {
  double amount;
  BillingStatus status;

  BillingChart.fromMap(Map<String, dynamic> map)
      : amount = map['amount'].toDouble(),
        status = BillingStatus.values[map['status']];
}
