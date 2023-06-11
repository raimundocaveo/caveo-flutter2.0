import 'package:flutter/material.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../components/description_tile.dart';

abstract class InvoiceDescriptionViewModelProtocol with ChangeNotifier {
  String get clientName;
  String get invoiceAmount;
  String get invoiceDescription;
  String get descriptionCounter;

  void didTapNextStep();
  void updateDescription(String? description);
}

class InvoiceDescriptionView extends StatelessWidget {
  final InvoiceDescriptionViewModelProtocol viewModel;

  const InvoiceDescriptionView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.invoiceDescriptionBuildInvoiceTitle,
      body: DefaultScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: Text(
                  l10n.invoiceDescriptionWhatInvoiceDescriptionLabel,
                  style: AppFonts.golosTextSemiBold(16, AppColors.black),
                ),
              ),
              DescriptionTile(
                title: viewModel.clientName,
                iconPath: Constants.icCompanyPath,
              ),
              const SizedBox(height: 24),
              DescriptionTile(
                title: viewModel.invoiceAmount,
                iconPath: Constants.icCoinValuePath,
              ),
              const SizedBox(height: 32),
              Text(
                l10n.invoiceDescriptionInformDescriptionLabel,
                style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
              ),
              const SizedBox(height: 8),
              AnimatedBuilder(
                animation: viewModel,
                builder: (_, __) {
                  return TextFormField(
                    minLines: 4,
                    maxLines: null,
                    initialValue: viewModel.invoiceDescription,
                    onChanged: viewModel.updateDescription,
                    keyboardType: TextInputType.multiline,
                    style: AppFonts.golosTextMedium(14, AppColors.darkGrey01),
                    decoration: InputDecoration(
                      hintText: l10n.invoiceDescriptionWriteHereInputHint,
                      counterText: viewModel.descriptionCounter,
                      counterStyle: AppFonts.golosTextRegular(14, AppColors.lightGrey),
                      hintStyle: AppFonts.golosTextRegular(14, AppColors.lightGrey),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.lightGrey04.withOpacity(0.5)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.blueHight.withOpacity(0.5)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              const Spacer(),
              SafeArea(
                child: RoundedButton(
                  flat: true,
                  flatColor: AppColors.green,
                  flatBorderColor: AppColors.green,
                  onPressed: viewModel.didTapNextStep,
                  label: l10n.invoiceDescriptionContinueInputTitle,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
