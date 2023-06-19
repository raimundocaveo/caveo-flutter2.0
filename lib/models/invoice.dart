import '../shared/models/empresa_model.dart';
import '../shared/models/servico_model.dart';
import '../support/enums/invoice_status.dart';
import 'client.dart';

class Invoice {
  int? id;
  int? clientId;
  int? enterpriseId;
  double? amount;
  Client? client;
  String? payday;
  String? xmlFile;
  String? pdfFile;
  String? cnaeCode;
  String? issueDate;
  String? description;
  String? observation;
  Empresa? enterprise;
  String? updatedAt;
  String? expectedDate;
  InvoiceStatus? status;
  String? cancellationReason;
  List<Servico>? services;

  Invoice();

  Invoice.fromMap(Map<String, dynamic> json) {
    id = json['id'];
    enterprise = json['enterprise'] != null ? Empresa.fromJson(json['enterprise']) : null;
    client = json['client'] != null ? Client.fromMap(json['client']) : null;
    status = InvoiceStatus.fromString(json['status']);
    description = json['description'];
    amount = double.tryParse(json['total'].toString())!;
    cnaeCode = json['cnaeCode'];
    updatedAt = json['updatedAt'];

    xmlFile = json['xmlFile'];
    pdfFile = json['pdfFile'];
    issueDate = json['issueDate'];
    payday = json['payday'];
    observation = json['observation'];
    clientId = json['clientId'];
    enterpriseId = json['enterpriseId'];
    cancellationReason = json['cancellationReason'];
    expectedDate = json['expectedDate'];

    if (json['services'] != null) {
      services = <Servico>[];
      json['services'].forEach((v) {
        v.addAll({'client': json['client'], 'enterprise': json['enterprise']});
        services!.add(Servico.fromJson(v));
      });
    }
  }

  static List<Invoice> fromMaps(List<dynamic> invoicesList) {
    return invoicesList.map((invoice) {
      return Invoice.fromMap(invoice);
    }).toList();
  }

  Map<String, dynamic> toMap() {
    final data = <String, dynamic>{};
    data['id'] = id;

    data['status'] = status;
    data['description'] = description;
    data['total'] = amount;
    data['cnaeCode'] = cnaeCode;
    data['issueDate'] = issueDate;
    data['payday'] = payday;
    data['observation'] = observation;
    data['cancellationReason'] = cancellationReason;
    data['pdfFile'] = pdfFile;
    data['xmlFile'] = xmlFile;
    data['expectedDate'] = expectedDate;
    data['servicesIds'] = services!.map((v) => v.id).toList();

    if (enterprise != null) {
      data['enterpriseId'] = enterprise!.id;
    } else {
      data['enterpriseId'] = enterpriseId;
    }

    if (client != null) {
      data['clientId'] = client!.id;
    } else {
      data['clientId'] = clientId;
    }

    return data;
  }
}
