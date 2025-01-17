class ProvisionedTaxes {
  final String id;
  final DateTime deadline;
  final String issuer;
  final num value;

  ProvisionedTaxes({
    required this.id,
    required this.deadline,
    required this.issuer,
    required this.value,
  });

  ProvisionedTaxes.fromMap(Map<String, dynamic> map)
      : id = map['id'],
        deadline = DateTime.parse(map['deadline']),
        issuer = map['issuer'],
        value = map['value'];
}
