import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../models/invoice_style.dart';
import '../styles/app_colors.dart';
import '../utils/constants.dart';
import '../utils/localize.dart';

enum InvoiceStatus {
  billed,
  notBilled,
  billingRequested,
  cancellationRequested,
  canceled,
  processingBilling,
  error;

  String get statusLabel {
    final l10n = Localize.instance.l10n;

    switch (this) {
      case InvoiceStatus.billed:
        return l10n.issuedInvoiceLabel;
      case InvoiceStatus.notBilled:
        return l10n.invoiceStatusNotBilledLabel;
      case InvoiceStatus.billingRequested:
        return l10n.invoiceStatusBillingRequestedLabel;
      case InvoiceStatus.cancellationRequested:
        return l10n.invoiceStatusCancellationRequestedLabel;
      case InvoiceStatus.canceled:
        return l10n.invoiceStatusCanceledLabel;
      case InvoiceStatus.processingBilling:
        return l10n.processingBillingLabel;
      case InvoiceStatus.error:
        return l10n.invoiceStatusErrorLabel;
    }
  }

  InvoiceStyle get style {
    final l10n = Localize.instance.l10n;

    switch (this) {
      case InvoiceStatus.billed:
        return InvoiceStyle(
          listingIconPath: Constants.icSuccessInvoicingPath,
          icon: FontAwesomeIcons.solidCircleCheck,
          color: AppColors.green,
        );

      case InvoiceStatus.billingRequested:
        return InvoiceStyle(
          listingIconPath: Constants.icRequestedPath,
          icon: FontAwesomeIcons.solidClock,
          color: AppColors.yellow,
          statusLabel: l10n.invoiceStatusWaitingLabel,
        );

      case InvoiceStatus.processingBilling:
        return InvoiceStyle(
          listingIconPath: Constants.icProcessingPath,
          icon: FontAwesomeIcons.solidClock,
          color: AppColors.blue,
        );

      case InvoiceStatus.canceled:
        return InvoiceStyle(
          listingIconPath: Constants.icCanceledPath,
          icon: Icons.remove_circle,
          color: AppColors.darkGrey04,
          statusLabel: l10n.invoiceStatusCanceledOperationLabel,
        );

      case InvoiceStatus.cancellationRequested:
        return InvoiceStyle(
          listingIconPath: Constants.icCanceledPath,
          icon: Icons.remove_circle,
          color: AppColors.darkGrey04,
          statusLabel: l10n.invoiceStatusCancellationOperationLabel,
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
