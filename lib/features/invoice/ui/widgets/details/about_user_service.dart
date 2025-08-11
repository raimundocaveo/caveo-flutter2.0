import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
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
    return InvoiceDescriptionContainerWidget(
      title: 'Prestador do serviço',
      children: [
        const InvoiceDescriptionItemContainerWidget(
          subtitle: 'Nome',
          child: AboutInvoiceTextWidget(
            text: 'Ana Carmina Serviços Médicos',
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        const InvoiceDescriptionItemContainerWidget(
          subtitle: 'CNPJ',
          child: AboutInvoiceTextWidget(
            text: '12.345.678/0001-90',
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        const InvoiceDescriptionItemContainerWidget(
          subtitle: 'E-mail',
          child: AboutInvoiceTextWidget(
            text: 'user-email@endereco.com',
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
      ],
    );
  }
}
