import 'package:flutter/material.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/components/default_text_area.dart';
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
  String? get errorText;
  bool get isDisabledButton;
  bool get isEditing;

  void didTapNextStep();
  void updateDescription(String? description);
  void updateNSFE(String? description);
}

class InvoiceDescriptionView extends StatelessWidget {
  final InvoiceDescriptionViewModelProtocol viewModel;

  const InvoiceDescriptionView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: viewModel.isEditing ? l10n.invoiceDescriptionBuildInvoiceEditTitle : l10n.invoiceDescriptionBuildInvoiceTitle,
      body: DefaultScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: AnimatedBuilder(
          animation: viewModel,
          builder: (_, __) {
            return Column(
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
                DefaultTextArea(
                  initialValue: viewModel.invoiceDescription,
                  errorText: viewModel.errorText,
                  onChanged: viewModel.updateDescription,
                  hintText: l10n.invoiceDescriptionWriteHereInputHint,
                  counterText: viewModel.descriptionCounter,
                ),
                const SizedBox(height: 8),
                const Spacer(),
                SafeArea(
                  child: RoundedButton(
                    flat: true,
                    disabled: viewModel.isDisabledButton,
                    flatColor: AppColors.green,
                    flatBorderColor: AppColors.green,
                    onPressed: viewModel.didTapNextStep,
                    label: l10n.invoiceDescriptionContinueInputTitle,
                  ),
                ),
                const SizedBox(height: 20),
              ],
            );
          },
        ),
      ),
    );
  }
}
