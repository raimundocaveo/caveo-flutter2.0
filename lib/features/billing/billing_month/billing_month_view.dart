import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

import '../../../shared/utils/gradients.dart';
import '../../../support/placeholders/empty_placeholder.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/localize.dart';
import 'billing_month_view_controller.dart';

abstract class BillingMonthViewModelProtocol extends ChangeNotifier {
  PdfController get pdfController;
}

class BillingMonthView<ViewModel extends BillingMonthProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const BillingMonthView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      backgroundColor: ApplicationColors.lightGrey03,
      appBar: AppBar(
        centerTitle: true,
        title: Text(l10n.report, style: AppFonts.golosTextMedium(18, AppColors.white)),
        flexibleSpace: Container(decoration: CaveoGradients.baseGradient(context)),
      ),
      body: PdfView(
        scrollDirection: Axis.vertical,
        controller: viewModel.pdfController,
        builders: PdfViewBuilders<DefaultBuilderOptions>(
          options: const DefaultBuilderOptions(),
          documentLoaderBuilder: (_) => const LoadingPlaceholder(),
          errorBuilder: (_, __) => EmptyPlaceholder(
            message: l10n.youDontHaveReportYet,
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top: 12.0),
        child: FloatingActionButton.extended(
          icon: const Icon(Icons.arrow_drop_down),
          label: Text(l10n.swipeDown, style: AppFonts.golosTextMedium(13, AppColors.white)),
          backgroundColor: Theme.of(context).primaryColor,
          onPressed: () => viewModel.pdfController.animateToPage(
            2,
            duration: const Duration(seconds: 1),
            curve: Curves.bounceOut,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
