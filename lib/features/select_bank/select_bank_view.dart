import 'package:flutter/material.dart';

import '../../support/components/default_new_scaffold.dart';
import '../../support/components/search_text_input.dart';
import '../../support/placeholders/loading_placeholder.dart';
import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/utils/localize.dart';
import 'bank_Item/bank_item_view.dart';

abstract class SelectBankViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  List<BankItemViewModelProtocol> get bankItemViewModels;

  void filterBank(String bankName);
}

class SelectBankView extends StatelessWidget {
  final SelectBankViewModelProtocol viewModel;
  const SelectBankView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: 'Selecione o Banco',
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const LoadingPlaceholder();

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),
                Text(
                  'Pesquise por um banco na lista abaixo',
                  style: AppFonts.golosTextSemiBold(16, AppColors.black),
                ),
                const SizedBox(height: 28),
                SearchTextInput(
                  onChanged: viewModel.filterBank,
                  hintText: l10n.searchByNameInputHint,
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 30, 0, 12),
                  child: Text(
                    l10n.selectBankLabel(viewModel.bankItemViewModels.length),
                    style: AppFonts.golosTextMedium(14, AppColors.grey),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: viewModel.bankItemViewModels.length,
                    itemBuilder: (_, index) {
                      return BankItemView(viewModel: viewModel.bankItemViewModels[index]);
                    },
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
