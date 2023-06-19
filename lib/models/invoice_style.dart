import 'package:flutter/widgets.dart';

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
