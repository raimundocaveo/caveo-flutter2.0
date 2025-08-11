import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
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
    return InvoiceDescriptionContainerWidget(
      title: 'Tomador do serviço',
      children: [
        const InvoiceDescriptionItemContainerWidget(
          subtitle: 'Nome',
          child: AboutInvoiceTextWidget(
            text: 'Hospital Sírio Libanês',
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        const InvoiceDescriptionItemContainerWidget(
          subtitle: 'Nome',
          child: AboutInvoiceTextWidget(
            text: '000.000.000/0001-01',
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        const InvoiceDescriptionItemContainerWidget(
          subtitle: 'Email',
          child: AboutInvoiceTextWidget(
            text: 'cliente-email@endereco.com',
          ),
        ),
      ],
    );
  }
}
