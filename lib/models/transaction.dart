class Transaction {
  String label;
  String value;

  Transaction({required this.label, required this.value});

  Transaction.fromMap(Map<String, dynamic> map)
      : label = map['label'],
        value = map['value'];
}
