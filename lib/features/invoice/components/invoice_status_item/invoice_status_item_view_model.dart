import 'package:flutter/cupertino.dart';

import '../../../../models/invoice.dart';
import 'invoice_status_item_view.dart';

class InvoiceStatusItemViewModel extends InvoiceStatusItemViewModelProtocol {
  final Invoice invoice;

  InvoiceStatusItemViewModel({required this.invoice});

  @override
  String get invoiceMessage => invoice.style.statusLabel ?? '';

  @override
  String get invoiceStatus => invoice.statusLabel;

  @override
  IconData get statusIcon => invoice.style.icon;

  @override
  Color get statusColor => invoice.style.color;
}
