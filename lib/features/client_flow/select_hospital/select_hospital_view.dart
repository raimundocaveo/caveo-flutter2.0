import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../design-system/tokens.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/search_text_input.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/placeholders/text_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';
import '../components/client_item/client_item_view.dart';
import '../components/skip_button.dart';

abstract class SelectHospitalViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  List<ClientItemViewModelProtocol> get clientItemViewModels;

  void didTapSkipStep();
  void onChangedSearchTextInput(String searchedtext);
}

class SelectHospitalView extends StatelessWidget {
  final SelectHospitalViewModelProtocol viewModel;

  const SelectHospitalView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.selectHospitalClientListLabel,
      actions: [
        SkipButton(
          onTap: viewModel.didTapSkipStep,
          title: l10n.selectHospitalSkipInputTitle,
        ),
      ],
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: AnimatedBuilder(
          animation: viewModel,
          builder: (_, __) {
            if (viewModel.isLoading) return const LoadingPlaceholder();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),
                Text(
                  l10n.selectHospitalChooseClientLabel,
                  style: Tokens.typography.paragraph01Medium,
                ),
                const SizedBox(height: 32),
                SearchTextInput(
                  onChanged: viewModel.onChangedSearchTextInput,
                  hintText: l10n.searchByNameInputHint,
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.selectHospitaClientsLabel(
                      viewModel.clientItemViewModels.length),
                  style: AppFonts.golosTextMedium(14, AppColors.lightGrey),
                ),
                const SizedBox(height: 16),
                _clientItemListWidget(l10n),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _clientItemListWidget(Localization l10n) {
    if (viewModel.clientItemViewModels.isNotEmpty) {
      return Expanded(
        child: ListView.builder(
          itemCount: viewModel.clientItemViewModels.length,
          itemBuilder: _clientItemBuilder,
        ),
      );
    }

    return Expanded(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            TextPlaceholder(
              title: l10n.selectHospitalNotFoundLabel,
              message: l10n.selectHospitalNotFoundInputHint,
            ),
            const Spacer(),
            SafeArea(
              child: RoundedButton(
                flat: true,
                label: l10n.selectHospitalRegisterNewClientInputTitle,
                onPressed: viewModel.didTapSkipStep,
                flatBorderColor: AppColors.green,
                flatColor: AppColors.green,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _clientItemBuilder(BuildContext context, int index) {
    final clientItemViewModel = viewModel.clientItemViewModels.elementAt(index);
    return ClientItemView(viewModel: clientItemViewModel);
  }
}
