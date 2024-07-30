// ignore_for_file: public_member_api_docs, sort_constructors_first
import '../shared/models/empresa_model.dart';
import '../shared/models/servico_model.dart';
import '../support/enums/invoice_status.dart';
import 'client.dart';

class Invoice {
  int? id;
  int? clientId;
  int? enterpriseId;
  int? cityServiceProvisionId;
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
  String? processedAt;
  InvoiceStatus? status;
  String? cancellationReason;
  List<Servico>? services;

  Invoice({
    this.id,
    this.clientId,
    this.enterpriseId,
    this.amount,
    this.client,
    this.payday,
    this.xmlFile,
    this.pdfFile,
    this.cnaeCode,
    this.issueDate,
    this.description,
    this.observation,
    this.enterprise,
    this.updatedAt,
    this.expectedDate,
    this.processedAt,
    this.cancellationReason,
    this.services,
  });

  Invoice.fromMap(Map<String, dynamic> json) {
    id = json['id'];
    enterprise = json['enterprise'] != null ? Empresa.fromJson(json['enterprise']) : null;
    client = json['client'] != null ? Client.fromMap(json['client']) : null;
    status = _stringToEnum(json['status']);
    description = json['description'];
    amount = double.tryParse(json['total'].toString())!;
    cnaeCode = json['cnaeCode'];
    updatedAt = json['updatedAt'];
    xmlFile = json['xmlFile'];
    pdfFile = json['pdfFile'];
    issueDate = json['issueDate'];
    expectedDate = json['expectedDate'];
    processedAt = json['processedAt'];
    payday = json['payday'];
    observation = json['observation'];
    clientId = json['clientId'];
    enterpriseId = int.tryParse(json['enterpriseId'].toString());
    cancellationReason = json['cancellationReason'];
    cityServiceProvisionId = json['cityServiceProvisionId'];

    if (json['services'] != null) {
      services = <Servico>[];
      json['services'].forEach((service) {
        service.addAll({'client': json['client'], 'enterprise': json['enterprise']});
        services?.add(Servico.fromJson(service));
      });
    }
  }

  static InvoiceStatus _stringToEnum(String value) {
    switch (value) {
      case 'FATURADO':
        return InvoiceStatus.billed;
      case 'NAO_FATURADO':
        return InvoiceStatus.notBilled;
      case 'FATURAMENTO_SOLICITADO':
        return InvoiceStatus.billingRequested;
      case 'CANCELAMENTO_SOLICITADO':
        return InvoiceStatus.cancellationRequested;
      case 'CANCELADO':
        return InvoiceStatus.canceled;
      case 'PROCESSANDO_FATURAMENTO':
        return InvoiceStatus.processingBilling;
      default:
        return InvoiceStatus.error;
    }
  }

  static List<Invoice> fromMaps(List<dynamic> invoicesList) {
    return invoicesList.map((invoice) {
      return Invoice.fromMap(invoice);
    }).toList();
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'total': amount,
      'client': client?.toMap(),
      'payday': payday,
      'xmlFile': xmlFile,
      'pdfFile': pdfFile,
      'cnaeCode': cnaeCode,
      'issueDate': issueDate,
      'description': description,
      'observation': observation,
      'enterprise': enterprise?.toJson(),
      'updatedAt': updatedAt,
      'expectedDate': expectedDate,
      'processedAt': processedAt,
      'cancellationReason': cancellationReason,
      'servicesIds': services?.map((v) => v.id).toList(),
      'clientId': client != null ? client?.id : clientId,
      'enterpriseId': enterprise != null ? enterprise?.id : enterpriseId,
      'cityServiceProvisionId': cityServiceProvisionId,
    };
  }
}
