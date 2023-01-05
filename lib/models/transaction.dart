class Transaction {
  final String type;
  final double value;
  final String date;
  final String title;

  Transaction({
    required this.type,
    required this.value,
    required this.date,
    required this.title,
  });

  Transaction.fromMap(Map<String, dynamic> map)
      : type = map['type'],
        date = map['date'],
        title = map['title'],
        value = (map['value'] ?? 0).toDouble();
}
