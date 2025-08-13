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

class PayerApiModel {
  final num id;
  final String name;
  final String documentNumber;
  final String email;

  PayerApiModel({
    required this.id,
    required this.name,
    required this.documentNumber,
    required this.email,
  });

  factory PayerApiModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return PayerApiModel(
        id: 0,
        name: '-',
        documentNumber: 'N/A',
        email: 'N/A',
      );
    }
    return PayerApiModel(
      id: json['id'] as num,
      name: json['name'] as String,
      documentNumber: json['cnpj'] as String? ?? 'N/A',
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
  final String expectedDate;
  final EnterpriseAccountApiModel enterprise;
  final PayerApiModel payer;
  final String? pdfFileUrl;
  final String? xmlFileUrl;

  InvoiceApiModel({
    required this.id,
    required this.total,
    required this.description,
    required this.status,
    required this.issueAt,
    required this.enterprise,
    required this.expectedDate,
    required this.payer,
    this.pdfFileUrl,
    this.xmlFileUrl,
  });

  factory InvoiceApiModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      throw Exception('JSON data is null');
    }

    try {
      final issueAt = json['issueAt'] as String?;
      return InvoiceApiModel(
        id: json['id'] as num,
        total: (json['total'] as num?)?.toDouble() ?? 0.0,
        description: json['description'] as String,
        status: InvoiceStatusApiModel.fromJson(json),
        issueAt: issueAt,
        expectedDate: json['expectedDate'] as String? ?? 'N/A',
        enterprise: EnterpriseAccountApiModel.fromJson(
          json['enterprise'] as Map<String, dynamic>,
        ),
        payer: PayerApiModel.fromJson(
          json['payer'] as Map<String, dynamic>?,
        ),
        pdfFileUrl: json['pdfFile'] as String?,
        xmlFileUrl: json['xmlFile'] as String?,
      );
    } on Object catch (e) {
      throw Exception('Erro ao converter InvoiceApiModel: ${e.toString()}');
    }
  }
}
