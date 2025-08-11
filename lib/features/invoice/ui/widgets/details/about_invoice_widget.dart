import 'package:flutter/material.dart';

import '../../../../../design-system/tokens.dart';
import 'invoice_description_container_widget.dart';
import 'invoice_description_item_container_widget.dart';

class AboutInvoiceWidget extends StatelessWidget {
  const AboutInvoiceWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InvoiceDescriptionContainerWidget(
      title: 'Sobre a nota fiscal',
      children: [
        InvoiceDescriptionItemContainerWidget(
          subtitle: 'Data de emissão',
          child: Text(
            '20/05/2024',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.darkBackground.s500,
            ),
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        const InvoiceDescriptionItemContainerWidget(
          subtitle: 'Descrição da nota',
          expandedContent: Text('fjdslkafj'),
        ),
      ],
    );
  }
}
