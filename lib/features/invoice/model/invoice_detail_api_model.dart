class InvoiceDetailApiModel {
  final int id;
  final double? total;
  final String? description;
  final String? pdfFile;
  final String? xmlFile;
  final String? ranfsFile;
  final String? log;
  final String? status;
  final String? expectedDate;
  final String? issueAt;
  final Enterprise enterprise;
  final Payer payer;
  final CityInfo cityInfo;
  final int sendCommunicationAttempt;

  InvoiceDetailApiModel({
    required this.id,
    this.total,
    this.description,
    this.pdfFile,
    this.xmlFile,
    this.ranfsFile,
    this.log,
    this.status,
    this.expectedDate,
    this.issueAt,
    required this.enterprise,
    required this.payer,
    required this.cityInfo,
    required this.sendCommunicationAttempt,
  });

  factory InvoiceDetailApiModel.fromJson(Map<String, dynamic> json) {
    return InvoiceDetailApiModel(
      id: json['id'],
      total: double.tryParse(json['total'].toString()) ?? 0.0,
      description: json['description'],
      pdfFile: json['pdfFile'],
      xmlFile: json['xmlFile'],
      ranfsFile: json['ranfsFile'],
      log: json['log'],
      status: json['status'],
      expectedDate: json['expectedDate'],
      issueAt: json['issueAt'],
      enterprise: Enterprise.fromJson(json['enterprise']),
      payer: Payer.fromJson(json['payer']),
      cityInfo: CityInfo.fromJson(json['cityInfo']),
      sendCommunicationAttempt: json['sendCommunicationAttempt'] ?? 0,
    );
  }
}

class Enterprise {
  final int id;
  final String documentNumber;
  final String name;

  Enterprise({
    required this.id,
    required this.documentNumber,
    required this.name,
  });

  factory Enterprise.fromJson(Map<String, dynamic> json) {
    return Enterprise(
      id: json['id'],
      documentNumber: json['documentNumber'],
      name: json['name'],
    );
  }
}

class Payer {
  final int id;
  final String email;
  final String name;
  final String documentNumber;

  Payer({
    required this.id,
    required this.email,
    required this.name,
    required this.documentNumber,
  });

  static String _firstNonEmpty(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key];
      if (value != null && value.toString().trim().isNotEmpty) {
        return value.toString();
      }
    }
    return '';
  }

  factory Payer.fromJson(Map<String, dynamic> json) {
    return Payer(
      id: json['id'],
      email: json['email'],
      name: json['name'],
      documentNumber: _firstNonEmpty(json, ['documentNumber', 'cnpj', 'cpf']),
    );
  }
}

class CityInfo {
  final String code;
  final String name;
  final String uf;
  final String displayName;

  CityInfo({
    required this.code,
    required this.name,
    required this.uf,
    required this.displayName,
  });

  factory CityInfo.fromJson(Map<String, dynamic> json) {
    return CityInfo(
      code: json['code'],
      name: json['name'],
      uf: json['uf'],
      displayName: json['displayName'],
    );
  }
}
