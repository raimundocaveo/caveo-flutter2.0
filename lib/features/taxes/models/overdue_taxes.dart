class OverdueTaxes {
  final int id;
  final String category;
  final DateTime deadline;
  final String status;
  final int value;

  OverdueTaxes({
    required this.id,
    required this.category,
    required this.deadline,
    required this.status,
    required this.value,
  });

  OverdueTaxes.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        category = map['category'],
        deadline = DateTime.parse(map['deadline']),
        status = map['status'],
        value = map['value'];
}

enum TaxesStatus { expired, expiring, settled }
