import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../viewmodel/invoice_detail_viewmodel.dart';
import 'invoice_description_container_widget.dart';
import 'invoice_description_item_container_widget.dart';

class AboutInvoiceWidget extends StatelessWidget {
  const AboutInvoiceWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceDetailViewModel>();
    return InvoiceDescriptionContainerWidget(
      title: 'Sobre a nota fiscal',
      children: [
        InvoiceDescriptionItemContainerWidget(
          subtitle: 'Data de emissão',
          child: Text(
            viewModel.invoice?.formatedExpectedDate() ?? 'Data não disponível',
            style: Tokens.typography.paragraph01Regular.copyWith(
              color: Tokens.colors.darkBackground.s500,
            ),
          ),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        InvoiceDescriptionItemContainerWidget(
          subtitle: 'Descrição da nota',
          expandedContent: Text(
              viewModel.invoice?.description ?? 'Descrição não disponível'),
        ),
      ],
    );
  }
}
