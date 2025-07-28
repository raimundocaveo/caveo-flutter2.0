class InvoiceStatusApiModel {
  final String status;

  InvoiceStatusApiModel({
    required this.status,
  });

  factory InvoiceStatusApiModel.fromString(String status) {
    if (status == 'pending') {
      return InvoiceStatusApiModel(status: 'pending');
    } else if (status == 'paid') {
      return InvoiceStatusApiModel(status: 'paid');
    } else if (status == 'cancelled') {
      return InvoiceStatusApiModel(status: 'cancelled');
    } else {
      throw Exception('Nota fiscal com status desconhecido');
    }
  }
}

class EnterpriseAccountApiModel {
  final String id;
  final String name;
  final String documentNumber;

  EnterpriseAccountApiModel({
    required this.id,
    required this.name,
    required this.documentNumber,
  });

  factory EnterpriseAccountApiModel.fromJson(Map<String, dynamic> json) {
    return EnterpriseAccountApiModel(
      id: json['id'] as String,
      name: json['name'] as String,
      documentNumber: json['documentNumber'] as String,
    );
  }
}

class InvoiceApiModel {
  final String id;
  final double total;
  final String description;
  final InvoiceStatusApiModel status;
  final DateTime issueAt;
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
    return InvoiceApiModel(
      id: json['id'] as String,
      total: (json['total'] as num).toDouble(),
      description: json['description'] as String,
      status: InvoiceStatusApiModel.fromString(json['status'] as String),
      issueAt: DateTime.parse(json['issueAt'] as String),
      enterprise: EnterpriseAccountApiModel.fromJson(
        json['enterprise'] as Map<String, dynamic>,
      ),
    );
  }
}
