import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../viewmodel/invoice_detail_viewmodel.dart';
import 'about_invoice_text_widget.dart';
import 'invoice_description_container_widget.dart';
import 'invoice_description_item_container_widget.dart';

class AboutUserServiceWidget extends StatefulWidget {
  const AboutUserServiceWidget({super.key});

  @override
  State<AboutUserServiceWidget> createState() => _AboutUserServiceWidgetState();
}

class _AboutUserServiceWidgetState extends State<AboutUserServiceWidget> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceDetailViewModel>();
    return InvoiceDescriptionContainerWidget(
      title: 'Prestador do serviço',
      children: [
        InvoiceDescriptionItemContainerWidget(
          subtitle: 'Nome',
          child: AboutInvoiceTextWidget(
            text: viewModel.invoice?.personalPayer.name ?? 'N/A',
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        InvoiceDescriptionItemContainerWidget(
          subtitle: 'CNPJ',
          child: AboutInvoiceTextWidget(
            text: viewModel
                    .invoice?.personalPayer.documentNumber.formattedValue ??
                'N/A',
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        InvoiceDescriptionItemContainerWidget(
          subtitle: 'E-mail',
          child: AboutInvoiceTextWidget(
            text: viewModel.invoice?.personalPayer.email ?? 'N/A',
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
      ],
    );
  }
}
