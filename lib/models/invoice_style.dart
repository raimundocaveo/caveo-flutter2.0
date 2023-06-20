import 'package:flutter/widgets.dart';

class FaturaStyle {
  final String? statusLabel;
  final String? statusStage;
  final String? listingIconPath;
  final IconData icon;
  final Color color;

  FaturaStyle({
    this.statusLabel,
    this.statusStage,
    required this.listingIconPath,
    required this.icon,
    required this.color,
  });
}
