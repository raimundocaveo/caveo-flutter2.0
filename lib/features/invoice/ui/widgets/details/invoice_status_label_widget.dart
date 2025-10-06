import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../viewmodel/invoice_detail_viewmodel.dart';

class InvoiceStatusLabelWidget extends StatelessWidget {
  const InvoiceStatusLabelWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceDetailViewModel>();
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Tokens.spacing.s16,
        vertical: Tokens.spacing.s4,
      ),
      decoration: BoxDecoration(
        color: viewModel.getStatusBgColor(viewModel.invoice?.status),
        borderRadius: BorderRadius.circular(Tokens.spacing.s80),
      ),
      child: Text(
        viewModel.invoice?.status.description() ?? 'Status desconhecido',
        style: Tokens.typography.paragraph01Medium.copyWith(
          color: viewModel.getStatusTitleColor(viewModel.invoice?.status),
        ),
      ),
    );
  }
}
