import 'package:flutter/material.dart';

import '../../../../models/invoice.dart';
import '../../../../support/styles/app_colors.dart';
import 'invoice_status_item_view.dart';

class InvoiceStatusItemViewModel extends InvoiceStatusItemViewModelProtocol {
  final Invoice invoice;

  InvoiceStatusItemViewModel({required this.invoice});

  @override
  String get invoiceMessage => invoice.status?.style.statusLabel ?? '';

  @override
  String get invoiceStatus => invoice.status?.statusLabel ?? '';

  @override
  IconData get statusIcon => invoice.status?.style.icon ?? Icons.error;

  @override
  Color get statusColor => invoice.status?.style.color ?? AppColors.lightRed;
}
