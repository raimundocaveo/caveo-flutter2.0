class OverdueTributes {
  final int id;
  final int month;
  final int year;
  final int type;
  final bool done;
  final String dctfWebReceiptNumber;
  final bool dctfWebInss;
  final String message;
  final int enterpriseId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime expiresAt;

  OverdueTributes({
    required this.id,
    required this.month,
    required this.year,
    required this.type,
    required this.done,
    required this.dctfWebReceiptNumber,
    required this.dctfWebInss,
    required this.message,
    required this.enterpriseId,
    required this.createdAt,
    required this.updatedAt,
    required this.expiresAt,
  });

  OverdueTributes.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        month = map['month'],
        year = map['year'],
        type = map['type'],
        done = map['done'],
        dctfWebReceiptNumber = map['dctfWebReceiptNumber'] ?? '',
        dctfWebInss = map['dctfWebInss'],
        message = map['message'],
        enterpriseId = map['enterpriseId'],
        createdAt = DateTime.parse(map['createdAt']),
        updatedAt = DateTime.parse(map['updatedAt']),
        expiresAt = DateTime.parse(map['expiresAt']);
}
