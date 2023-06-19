import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../shared/models/empresa_model.dart';
import '../shared/models/servico_model.dart';
import '../support/enums/invoice_status.dart';
import '../support/styles/app_colors.dart';
import 'client.dart';

class FaturaStyle {
  final String? statusLabel;
  final String? statusStage;
  final IconData icon;
  final Color color;

  FaturaStyle({
    this.statusLabel,
    this.statusStage,
    required this.icon,
    required this.color,
  });
}

class Invoice {
  int? id;
  int? clientId;
  int? enterpriseId;
  String? status;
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
  String? cancellationReason;
  List<Servico>? services;

  Invoice();

  InvoiceStatus get statusEnum {
    switch (status) {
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
      default:
        return InvoiceStatus.erro;
    }
  }

  String get statusLabel {
    switch (status) {
      case 'FATURADO':
        return 'Faturado';
      case 'NAO_FATURADO':
        return 'Não faturado';
      case 'FATURAMENTO_SOLICITADO':
        return 'Faturamento solicitado';
      case 'CANCELAMENTO_SOLICITADO':
        return 'Cancelamento solicitado';
      case 'ERRO_FATURAMENTO':
        return 'Erro no faturamento';
      case 'ERRO_CANCELAMENTO':
        return 'Erro no cancelamento';
      case 'CANCELADO':
        return 'Cancelado';
      case 'ERRO':
        return 'Error';
      default:
        return 'Não definido';
    }
  }

  FaturaStyle get style {
    switch (statusEnum) {
      case InvoiceStatus.billed:
        return FaturaStyle(
          icon: FontAwesomeIcons.solidCircleCheck,
          color: const Color(0xFF12C869),
        );

      case InvoiceStatus.billingRequested:
        return FaturaStyle(
          icon: FontAwesomeIcons.solidClock,
          color: const Color(0xFFFFBB00),
          statusLabel: 'Aguardando Prefeitura',
        );

      case InvoiceStatus.canceled:
        return FaturaStyle(
          icon: Icons.remove_circle,
          color: const Color(0xFF39404A),
          statusLabel: 'Cancelamento realizado pelo usuário',
        );

      case InvoiceStatus.cancellationRequested:
        return FaturaStyle(
          icon: Icons.remove_circle,
          color: const Color(0xFF39404A),
          statusLabel: 'Cancelamento realizado pelo usuário',
        );

      case InvoiceStatus.notBilled:
        return FaturaStyle(
          icon: FontAwesomeIcons.solidClock,
          color: AppColors.grey,
        );

      default:
        return FaturaStyle(icon: Icons.error, color: AppColors.lightRed);
    }
  }

  Invoice.fromMap(Map<String, dynamic> json) {
    id = json['id'];
    enterprise = json['enterprise'] != null ? Empresa.fromJson(json['enterprise']) : null;
    client = json['client'] != null ? Client.fromMap(json['client']) : null;
    status = json['status'];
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
