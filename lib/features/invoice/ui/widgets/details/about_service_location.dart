import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../../../../design-system/tokens.dart';
import '../../viewmodel/invoice_detail_viewmodel.dart';
import 'invoice_description_container_widget.dart';
import 'invoice_description_item_container_widget.dart';

class AboutServiceLocation extends StatefulWidget {
  const AboutServiceLocation({super.key});

  @override
  State<AboutServiceLocation> createState() => _AboutServiceLocationState();
}

class _AboutServiceLocationState extends State<AboutServiceLocation> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<InvoiceDetailViewModel>();
    return InvoiceDescriptionContainerWidget(
      title: 'Local de Prestação de Serviço',
      children: [
        InvoiceDescriptionItemContainerWidget(
          subtitle: 'Cidade',
          child: Text(viewModel.invoice?.cityDetail.city ?? 'N/A'),
        ),
        SizedBox(
          height: Tokens.spacing.s20,
        ),
        InvoiceDescriptionItemContainerWidget(
          subtitle: 'Estado',
          child: Text(viewModel.invoice?.cityDetail.uf ?? 'N/A'),
        ),
      ],
    );
  }
}
