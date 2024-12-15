class BankingTaxes {
  final int id;
  final String category;
  final DateTime deadline;
  final String status;
  final num value;
  final DateTime? paymentDate;

  BankingTaxes({
    required this.id,
    required this.category,
    required this.deadline,
    required this.status,
    required this.value,
    this.paymentDate,
  });

  factory BankingTaxes.fromMap(Map<String, dynamic> map) {
    return BankingTaxes(
      id: map['id'],
      category: map['category'],
      deadline: DateTime.parse(map['deadline']),
      status: map['status'],
      value: map['value'],
      paymentDate: map['paymentDate'] != null
          ? DateTime.parse(map['paymentDate'])
          : null,
    );
  }
}
