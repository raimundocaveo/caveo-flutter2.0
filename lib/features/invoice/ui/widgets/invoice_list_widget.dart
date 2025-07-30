import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../design-system/tokens.dart';
import '../viewmodel/invoice_viewmodel.dart';
import 'invoice_container_widget.dart';

class InvoiceListWidget extends StatefulWidget {
  const InvoiceListWidget({
    super.key,
    required InvoiceViewModel viewModel,
  }) : _viewModel = viewModel;

  final InvoiceViewModel _viewModel;

  @override
  State<InvoiceListWidget> createState() => _InvoiceListWidgetState();
}

class _InvoiceListWidgetState extends State<InvoiceListWidget> {
  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: widget._viewModel.getInvoiceListCommand.isRunning,
      child: _isEmptyList
          ? const EmptyListWidget()
          : ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget._viewModel.invoiceList.length,
              separatorBuilder: (context, index) =>
                  SizedBox(height: Tokens.spacing.s12),
              itemBuilder: (context, index) {
                return InvoiceContainerWidget(
                  issueAt: widget._viewModel.invoiceList[index].issueDate,
                  enterpriseName:
                      widget._viewModel.invoiceList[index].enterpriseId,
                );
              },
            ),
    );
  }

  bool get _isEmptyList {
    return widget._viewModel.invoiceList.isEmpty ||
        widget._viewModel.getInvoiceListCommand.isFailure;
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
