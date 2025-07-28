import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../design-system/tokens.dart';
import '../viewmodel/invoice_viewmodel.dart';
import 'invoice_container_widget.dart';

class InvoiceListWidget extends StatelessWidget {
  const InvoiceListWidget({
    super.key,
    required InvoiceViewModel viewModel,
  }) : _viewModel = viewModel;

  final InvoiceViewModel _viewModel;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: _viewModel.getInvoiceListCommand.isRunning,
      child: _isEmptyList
          ? const EmptyListWidget()
          : ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _viewModel.invoiceList.length,
              itemBuilder: (context, index) {
                return InvoiceContainerWidget(
                  issueAt: _viewModel.invoiceList[index].issueDate.issueDate,
                  enterpriseName: _viewModel.invoiceList[index].enterpriseId,
                );
              },
            ),
    );
  }

  bool get _isEmptyList {
    return _viewModel.invoiceList.isEmpty ||
        _viewModel.getInvoiceListCommand.isFailure;
  }
}

class EmptyListWidget extends StatelessWidget {
  const EmptyListWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: Tokens.spacing.s16),
        SizedBox(
          height: 80,
          child: Text(
            'Nenhuma nota fiscal encontrada',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.neutral.s500,
            ),
          ),
        ),
      ],
    );
  }
}
