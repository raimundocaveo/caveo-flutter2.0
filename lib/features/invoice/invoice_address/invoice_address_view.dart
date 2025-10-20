import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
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
                  style: Tokens.typography.heading01Medium.copyWith(
                    color: Tokens.colors.neutralDark.s500,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    l10n.invoiceAddressServiceLocationLabel,
                    style: Tokens.typography.heading02Regular.copyWith(
                      color: Tokens.colors.neutralDark.s500,
                    ),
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
                          color: Tokens.colors.brand.s50,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Center(
                          child: Icon(
                            FontAwesomeIcons.locationDot,
                            color: Tokens.colors.brand.s700,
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
                            style: Tokens.typography.paragraph01Medium.copyWith(
                              color: Tokens.colors.neutralDark.s700,
                            ),
                          ),
                          Text(
                            l10n.invoiceAddressCurrentLocationLabel,
                            style: Tokens.typography.paragraph02Medium.copyWith(
                              color: Tokens.colors.brand.s700,
                            ),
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
                              : AppColors.blueHight.withAlpha(13), // 0.05 * 255 = 12.75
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
                          style: Tokens.typography.paragraph01Medium.copyWith(
                            color: viewModel.isForbiddenToChangeInvoiceAddress
                                ? Tokens.colors.neutralDark.s200
                                : Tokens.colors.brand.s700,
                        ),
                      ),
                      )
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
                      return ButtonWidget(
                        isDisabled: viewModel.isButtonDisabled,
                        onPressed: viewModel.didTapNextStep,
                        text: l10n.invoiceAddressNextInputTitle,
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
