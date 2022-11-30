class DescriptionReport {
  final int id;
  final String name;
  final double value;

  DescriptionReport.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        name = map['name'],
        value = map['value'].toDouble();
}
