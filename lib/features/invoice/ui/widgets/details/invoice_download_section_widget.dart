import 'package:flutter/material.dart';
import '../../../../../design-system/tokens.dart';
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
        InvoiceDownloadItemWidget(
          label: 'Baixar nota em PDF',
          onTap: () {},
        ),
        SizedBox(
          height: Tokens.spacing.s16,
        ),
        Divider(
          height: 1,
          color: Tokens.colors.neutralDark.s50,
        ),
        SizedBox(
          height: Tokens.spacing.s16,
        ),
        InvoiceDownloadItemWidget(
          label: 'Baixar nota em XML',
          onTap: () {},
        ),
        SizedBox(
          height: Tokens.spacing.s16,
        ),
        Divider(
          height: 1,
          color: Tokens.colors.neutralDark.s50,
        ),
        SizedBox(
          height: Tokens.spacing.s16,
        ),
        InvoiceDownloadItemWidget(
          label: 'Reenviar nota',
          icon: Icons.send_outlined,
          onTap: () {},
        ),
        SizedBox(
          height: Tokens.spacing.s16,
        ),
        Divider(
          height: 1,
          color: Tokens.colors.neutralDark.s50,
        ),
        SizedBox(
          height: Tokens.spacing.s16,
        ),
      ],
    );
  }
}
