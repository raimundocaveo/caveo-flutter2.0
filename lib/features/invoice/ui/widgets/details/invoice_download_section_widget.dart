import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../design-system/tokens.dart';
import '../../viewmodel/invoice_detail_viewmodel.dart';
import 'invoice_download_item_widget.dart';

class InvoiceDownloadSectionWidget extends StatefulWidget {
  const InvoiceDownloadSectionWidget({super.key});

  @override
  State<InvoiceDownloadSectionWidget> createState() =>
      _InvoiceDownloadSectionWidgetState();
}

class _InvoiceDownloadSectionWidgetState
    extends State<InvoiceDownloadSectionWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Visibility(
          visible:
              context.watch<InvoiceDetailViewModel>().invoice?.pdfFileUrl !=
                  null,
          child: _PDFSection(),
        ),
        SizedBox(
          height: Tokens.spacing.s8,
        ),
        Visibility(
          visible:
              context.watch<InvoiceDetailViewModel>().invoice?.xmlFileUrl !=
                  null,
          child: _XMLSection(),
        ),
        SizedBox(
          height: Tokens.spacing.s8,
        ),
        Visibility(
          visible:
              context.watch<InvoiceDetailViewModel>().invoice?.ranfsFileUrl !=
                  null,
          child: _RanfsSection(),
        ),
      ],
    );
  }
}

class _PDFSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceDetailViewModel>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InvoiceDownloadItemWidget(
          label: 'Baixar nota em PDF',
          onTap: () {
            viewModel.downloadFileCommand
                .execute(viewModel.invoice?.pdfFileUrl);
          },
        ),
        SizedBox(
          height: Tokens.spacing.s8,
        ),
        Divider(
          height: 1,
          color: Tokens.colors.neutralDark.s50,
        ),
      ],
    );
  }
}

class _RanfsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceDetailViewModel>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InvoiceDownloadItemWidget(
          label: 'Baixar RANFS',
          onTap: () {
            viewModel.downloadFileCommand
                .execute(viewModel.invoice?.ranfsFileUrl);
          },
        ),
        SizedBox(
          height: Tokens.spacing.s8,
        ),
        Divider(
          height: 1,
          color: Tokens.colors.neutralDark.s50,
        ),
      ],
    );
  }
}

class _XMLSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceDetailViewModel>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InvoiceDownloadItemWidget(
          label: 'Baixar nota em XML',
          onTap: () {
            viewModel.downloadFileCommand.execute(
              viewModel.invoice?.xmlFileUrl,
            );
          },
        ),
        SizedBox(
          height: Tokens.spacing.s8,
        ),
        Divider(
          height: 1,
          color: Tokens.colors.neutralDark.s50,
        ),
      ],
    );
  }
}
