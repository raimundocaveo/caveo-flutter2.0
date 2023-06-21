import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../shared/components/rounded_button.dart';
import '../../support/components/default_form.dart';
import '../../support/components/default_new_scaffold.dart';
import '../../support/extensions/widget_extension.dart';
import '../../support/placeholders/loading_placeholder.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/utils/localize.dart';

abstract class BankDataViewModelProtocol with ChangeNotifier {
  String get bankName;
  String? get agencyNumber;
  String? get accountNumber;
  String? get agencyErrorText;
  String? get accountErrorText;

  bool get isLoading;
  bool get isChangeData;

  void didTapSelectBank();
  void didTapSaveBank();

  void updateAgency(String agency);
  void updateAccountNumber(String accountNumber);
}

class BankDataView extends StatelessWidget {
  final BankDataViewModelProtocol viewModel;
  const BankDataView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
        floatingActionButton: AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              return _floatingActionButtonWidget('Atualizar');
            }),
        title: l10n.bankDataBankDataTitle,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: AnimatedBuilder(
              animation: viewModel,
              builder: (_, __) {
                if (viewModel.isLoading) return const LoadingPlaceholder();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.bankLabel,
                      style: AppFonts.golosTextMedium(14, AppColors.darkGrey),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                        onPressed: viewModel.didTapSelectBank,
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(20, 54),
                          elevation: 0,
                          backgroundColor: AppColors.white,
                          shape: const StadiumBorder(),
                          side: BorderSide(
                            color: AppColors.lightGrey04.withOpacity(0.5),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              viewModel.bankName,
                              style: AppFonts.golosTextRegular(14, AppColors.grey),
                            ),
                            const Icon(
                              Icons.keyboard_arrow_down,
                              color: AppColors.lightGrey02,
                            ),
                          ],
                        )),
                    const SizedBox(height: 24),
                    DefaultForm(
                      labelText: l10n.agencyLabel,
                      hintText: l10n.bankDataAccountExampleInputLabel,
                      initialValue: viewModel.agencyNumber,
                      onChanged: viewModel.updateAgency,
                      errorText: viewModel.agencyErrorText,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    ),
                    const SizedBox(height: 24),
                    DefaultForm(
                      labelText: l10n.accountLabel,
                      hintText: l10n.bankDataAccountExampleInputLabel,
                      initialValue: viewModel.accountNumber,
                      onChanged: viewModel.updateAccountNumber,
                      errorText: viewModel.accountErrorText,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    ),
                  ],
                );
              }),
        ));
  }

  Widget _floatingActionButtonWidget(String label) {
    return RoundedButton(
      disabled: !viewModel.isChangeData,
      flat: true,
      flatColor: AppColors.green,
      label: label,
      onPressed: viewModel.didTapSaveBank,
    ).visibility(!viewModel.isLoading);
  }
}
