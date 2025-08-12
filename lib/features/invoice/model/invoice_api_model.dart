class InvoiceStatusApiModel {
  final String status;

  InvoiceStatusApiModel({
    required this.status,
  });

  factory InvoiceStatusApiModel.fromJson(Map<String, dynamic> json) {
    final status = json['status'] as String;
    return InvoiceStatusApiModel(status: status);
  }
}

class EnterpriseAccountApiModel {
  final num id;
  final String name;
  final String documentNumber;
  final String email;

  EnterpriseAccountApiModel({
    required this.id,
    required this.name,
    required this.documentNumber,
    required this.email,
  });

  factory EnterpriseAccountApiModel.fromJson(Map<String, dynamic> json) {
    return EnterpriseAccountApiModel(
      id: json['id'] as num,
      name: json['name'] as String,
      documentNumber: json['documentNumber'] as String,
      email: json['email'] as String? ?? 'N/A',
    );
  }
}

class InvoiceApiModel {
  final num id;
  final double total;
  final String description;
  final InvoiceStatusApiModel status;
  final String? issueAt;
  final EnterpriseAccountApiModel enterprise;

  InvoiceApiModel({
    required this.id,
    required this.total,
    required this.description,
    required this.status,
    required this.issueAt,
    required this.enterprise,
  });

  factory InvoiceApiModel.fromJson(Map<String, dynamic> json) {
    final issueAt = json['issueAt'] as String?;
    return InvoiceApiModel(
      id: json['id'] as num,
      total: (json['total'] as num).toDouble(),
      description: json['description'] as String,
      status: InvoiceStatusApiModel.fromJson(json),
      issueAt: issueAt,
      enterprise: EnterpriseAccountApiModel.fromJson(
        json['enterprise'] as Map<String, dynamic>,
      ),
    );
  }
}
