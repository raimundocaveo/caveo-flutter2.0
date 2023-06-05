import 'package:flutter/material.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';
import '../components/date_radio.dart';
import 'invoice_date_view_model.dart';

abstract class InvoiceDateViewModelProtocol extends ChangeNotifier {
  String get clientName;
  String get invoiceAmount;
  DateMode get radioState;

  void didTapNextStep();
  void didTapBillingNow(DateMode? dateMode);
  void didTapChooseDate(DateMode? dateMode);
}

class InvoiceDateView<ViewModel extends InvoiceDateViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const InvoiceDateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.invoiceDateBuildInvoiceLabel,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Text(
                l10n.invoiceDateChooseInvoiceDateLabel,
                style: AppFonts.golosTextSemiBold(16, AppColors.black),
              ),
            ),
            Row(
              children: [
                const SvgViewer(assetPath: Constants.icCompanyPath),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    viewModel.clientName,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.golosTextRegular(14, AppColors.black),
                  ),
                )
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                const SvgViewer(
                  assetPath: Constants.icCoinValuePath,
                  colorFilter: ColorFilter.mode(AppColors.blueHight, BlendMode.srcIn),
                ),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    viewModel.invoiceAmount,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.golosTextRegular(14, AppColors.black),
                  ),
                )
              ],
            ),
            const SizedBox(height: 32),
            AnimatedBuilder(
              animation: viewModel,
              builder: (_, __) {
                return Column(
                  children: [
                    DateRadio(
                      radioValue: DateMode.now,
                      radioGroup: viewModel.radioState,
                      title: l10n.invoiceDateInvoiceNowInputTitle,
                      onTap: viewModel.didTapBillingNow,
                    ),
                    const SizedBox(height: 16),
                    DateRadio(
                      radioValue: DateMode.future,
                      radioGroup: viewModel.radioState,
                      title: l10n.invoiceDateChooseDateInputTitle,
                      onTap: viewModel.didTapChooseDate,
                    ),
                  ],
                );
              },
            ),
            const Spacer(),
            SafeArea(
              child: RoundedButton(
                flat: true,
                flatColor: AppColors.green,
                flatBorderColor: AppColors.green,
                onPressed: viewModel.didTapNextStep,
                label: l10n.invoiceDateContinueInputTitle,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
