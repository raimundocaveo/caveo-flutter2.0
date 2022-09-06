import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

import '../../../shared/utils/gradients.dart';
import '../../../support/placeholders/empty_placeholder.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import 'billing_month_view_controller.dart';

abstract class BillingMonthViewModelProtocol extends ChangeNotifier {
  PdfController get pdfController;
}

class BillingMonthView<ViewModel extends BillingMonthProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const BillingMonthView({Key key, @required this.viewModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(l10n.monthBilling, style: ApplicationTypography.poppinsMediumWhite(18)),
        flexibleSpace: Container(decoration: CaveoGradients.baseGradient(context)),
      ),
      body: PdfView(
        controller: viewModel.pdfController,
        builders: PdfViewBuilders<DefaultBuilderOptions>(
          options: const DefaultBuilderOptions(),
          documentLoaderBuilder: (_) => const LoadingPlaceholder(),
          errorBuilder: (_, __) => EmptyPlaceholder(
            message: l10n.billingMonthingEmpty,
          ),
        ),
      ),
    );
  }
}
