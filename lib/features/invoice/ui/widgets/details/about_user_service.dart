import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../model/service_provider.dart';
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
            text: viewModel.invoice?.serviceProvider.name ?? 'N/A',
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        InvoiceDescriptionItemContainerWidget(
          subtitle: 'CNPJ',
          child: AboutInvoiceTextWidget(
            text: ServiceProvider.formatDocumentNumber(
              viewModel.invoice?.serviceProvider.documentNumber,
            ),
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        InvoiceDescriptionItemContainerWidget(
          subtitle: 'E-mail',
          child: AboutInvoiceTextWidget(
            text: viewModel.invoice?.serviceProvider.email ?? 'N/A',
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
      ],
    );
  }
}
