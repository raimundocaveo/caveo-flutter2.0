class OverdueTributes {
  final int id;
  final String category;
  final DateTime deadline;
  final String status;

  OverdueTributes({
    required this.id,
    required this.category,
    required this.deadline,
    required this.status,
  });

  OverdueTributes.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        category = map['category'],
        deadline = DateTime.parse(map['deadline']),
        status = map['status'];
}
