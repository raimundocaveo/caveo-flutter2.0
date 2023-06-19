import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../models/invoice_style.dart';
import '../styles/app_colors.dart';

enum InvoiceStatus {
  billed,
  notBilled,
  billingRequested,
  cancellationRequested,
  canceled,
  erro;

  static InvoiceStatus fromString(String value) {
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
      default:
        return InvoiceStatus.erro;
    }
  }

  String get statusLabel {
    switch (this) {
      case InvoiceStatus.billed:
        return 'Faturado';
      case InvoiceStatus.notBilled:
        return 'Não faturado';
      case InvoiceStatus.billingRequested:
        return 'Faturamento solicitado';
      case InvoiceStatus.cancellationRequested:
        return 'Cancelamento solicitado';
      case InvoiceStatus.canceled:
        return 'Cancelado';
      case InvoiceStatus.erro:
        return 'Erro';
    }
  }

  FaturaStyle get style {
    switch (this) {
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
}
