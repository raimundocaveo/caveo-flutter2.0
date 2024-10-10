import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/enums/address_mode.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';
import '../components/address_radio_button.dart';

abstract class InvoiceAddressViewModelProtocol extends ChangeNotifier {
  bool get isButtonDisabled;
  bool get isLoading;
  String get clientName;
  String get clientCity;
  AddressMode get radioState;
  bool get isForbiddenToChangeInvoiceAddress;

  void didTapNextStep();
  void didTapRadioButton(AddressMode? mode);
}

class InvoiceAddressView extends StatelessWidget {
  final InvoiceAddressViewModelProtocol viewModel;

  const InvoiceAddressView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.defaultIssueInvoice,
      body: DefaultScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: AnimatedBuilder(
          animation: viewModel,
          builder: (_, __) {
            if (viewModel.isLoading) return const LoadingPlaceholder();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 32),
                Text(
                  l10n.invoiceAddressLabel,
                  style: AppFonts.golosTextSemiBold(16, AppColors.black),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    l10n.invoiceAddressServiceLocationLabel,
                    style: AppFonts.golosTextRegular(14, AppColors.grey),
                  ),
                ),
                const SizedBox(height: 32),
                AddressRadioButton(
                  onTap: viewModel.didTapRadioButton,
                  radioGroup: viewModel.radioState,
                  radioValue: AddressMode.current,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.blueHight.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Center(
                          child: Icon(
                            FontAwesomeIcons.locationDot,
                            color: AppColors.blueHight,
                            size: 16,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            viewModel.clientCity,
                            style: AppFonts.golosTextMedium(14, AppColors.black),
                          ),
                          Text(
                            l10n.invoiceAddressCurrentLocationLabel,
                            style: AppFonts.golosTextRegular(13, AppColors.grey),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                AddressRadioButton(
                  disabled: viewModel.isForbiddenToChangeInvoiceAddress,
                  onTap: viewModel.didTapRadioButton,
                  radioGroup: viewModel.radioState,
                  radioValue: AddressMode.selection,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: viewModel.isForbiddenToChangeInvoiceAddress
                              ? AppColors.lightGrey04
                              : AppColors.blueHight.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Center(
                          child: Icon(
                            FontAwesomeIcons.plus,
                            color: viewModel.isForbiddenToChangeInvoiceAddress
                                ? AppColors.white
                                : AppColors.blueHight,
                            size: 16,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          l10n.invoiceAddressAddNewLocationLabel,
                          style: AppFonts.golosTextRegular(
                              14,
                              viewModel.isForbiddenToChangeInvoiceAddress
                                  ? AppColors.lightGrey
                                  : AppColors.black),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.forbiddenToChangeAddressMessage,
                  style: AppFonts.golosTextRegular(12, AppColors.grey),
                ).visibility(viewModel.isForbiddenToChangeInvoiceAddress),
                const Spacer(),
                SafeArea(
                  child: AnimatedBuilder(
                    animation: viewModel,
                    builder: (_, __) {
                      return RoundedButton(
                        flatBorderColor: AppColors.green,
                        disabled: viewModel.isButtonDisabled,
                        onPressed: viewModel.didTapNextStep,
                        label: l10n.invoiceAddressNextInputTitle,
                      );
                    },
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
