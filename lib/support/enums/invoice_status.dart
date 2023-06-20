import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../models/invoice_style.dart';
import '../styles/app_colors.dart';
import '../utils/constants.dart';

enum InvoiceStatus {
  billed,
  notBilled,
  billingRequested,
  cancellationRequested,
  canceled,
  error;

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
      case InvoiceStatus.error:
        return 'Erro';
    }
  }

  InvoiceStyle get style {
    switch (this) {
      case InvoiceStatus.billed:
        return InvoiceStyle(
          listingIconPath: Constants.icSuccessInvoicingPath,
          icon: FontAwesomeIcons.solidCircleCheck,
          color: const Color(0xFF12C869),
        );

      case InvoiceStatus.billingRequested:
        return InvoiceStyle(
          listingIconPath: Constants.icRequestedPath,
          icon: FontAwesomeIcons.solidClock,
          color: const Color(0xFFFFBB00),
          statusLabel: 'Aguardando Prefeitura',
        );

      case InvoiceStatus.canceled:
        return InvoiceStyle(
          listingIconPath: Constants.icCanceledPath,
          icon: Icons.remove_circle,
          color: const Color(0xFF39404A),
          statusLabel: 'Cancelamento realizado pelo usuário',
        );

      case InvoiceStatus.cancellationRequested:
        return InvoiceStyle(
          listingIconPath: Constants.icCanceledPath,
          icon: Icons.remove_circle,
          color: const Color(0xFF39404A),
          statusLabel: 'Cancelamento realizado pelo usuário',
        );

      case InvoiceStatus.notBilled:
        return InvoiceStyle(
          listingIconPath: Constants.icRequestedPath,
          icon: FontAwesomeIcons.solidClock,
          color: AppColors.grey,
        );

      default:
        return InvoiceStyle(
          listingIconPath: Constants.icErrorInvoicingPath,
          icon: Icons.error,
          color: AppColors.lightRed,
        );
    }
  }
}
