import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../viewmodel/invoice_detail_viewmodel.dart';
import 'about_invoice_text_widget.dart';
import 'invoice_description_container_widget.dart';
import 'invoice_description_item_container_widget.dart';

class AboutPayerService extends StatefulWidget {
  const AboutPayerService({super.key});

  @override
  State<AboutPayerService> createState() => _AboutPayerServiceState();
}

class _AboutPayerServiceState extends State<AboutPayerService> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceDetailViewModel>();
    return InvoiceDescriptionContainerWidget(
      title: 'Tomador do serviço',
      children: [
        InvoiceDescriptionItemContainerWidget(
          subtitle: 'Nome',
          child: AboutInvoiceTextWidget(
            text: viewModel.invoice?.serviceRecipient.name ?? 'N/A',
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        InvoiceDescriptionItemContainerWidget(
          subtitle: viewModel
                  .invoice?.serviceRecipient.documentNumber.labelDocument ??
              '-',
          child: AboutInvoiceTextWidget(
            text:
                viewModel.invoice?.serviceRecipient.documentNumber.tryFormat ??
                    'N/A',
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        InvoiceDescriptionItemContainerWidget(
          subtitle: 'Email',
          child: AboutInvoiceTextWidget(
            text: viewModel.invoice?.serviceRecipient.email ?? 'N/A',
          ),
        ),
      ],
    );
  }
}
