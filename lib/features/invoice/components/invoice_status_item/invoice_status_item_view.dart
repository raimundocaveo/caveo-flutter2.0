import 'package:flutter/material.dart';

abstract class InvoiceStatusItemViewModel {}

class InvoiceStatusItemView extends StatelessWidget {
  final InvoiceStatusItemViewModel viewModel;

  const InvoiceStatusItemView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
