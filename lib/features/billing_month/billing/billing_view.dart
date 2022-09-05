import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

import '../../../shared/utils/gradients.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import 'billing_view_controller.dart';

abstract class BillingMonthViewModelProtocol extends ChangeNotifier {
  PdfController pdfController();
  void exit(BuildContext context);
  void onTapDownload();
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
        title: Text(l10n.monthBilling),
        flexibleSpace: Container(decoration: CaveoGradients.baseGradient(context)),
      ),
      body: PdfView(
        controller: viewModel.pdfController(),
        builders: PdfViewBuilders<DefaultBuilderOptions>(
          options: const DefaultBuilderOptions(),
          documentLoaderBuilder: (_) => const LoadingPlaceholder(),
          errorBuilder: ((_, __) => AlertDialog(
                title: Text(l10n.emptyList, style: ApplicationTypography.poppinsSemiBoldDarkGray(18)),
                actions: [
                  TextButton(
                      onPressed: () => viewModel.exit(context),
                      child: Text(l10n.cancel, style: ApplicationTypography.poppinsRegularDarkGray(16))),
                ],
              )),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: FloatingActionButton(
          child: const Icon(Icons.download),
          backgroundColor: Theme.of(context).primaryColor,
          onPressed: viewModel.onTapDownloadFile,
        ),
      ),
    );
  }
}
