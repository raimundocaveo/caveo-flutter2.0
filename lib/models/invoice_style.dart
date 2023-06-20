import 'package:flutter/widgets.dart';

class InvoiceStyle {
  final String? statusLabel;
  final String? statusStage;
  final String? listingIconPath;
  final IconData icon;
  final Color color;

  InvoiceStyle({
    this.statusLabel,
    this.statusStage,
    required this.listingIconPath,
    required this.icon,
    required this.color,
  });
}
