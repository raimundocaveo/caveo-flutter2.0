import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/components/search_text_input.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/placeholders/text_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';
import '../components/city_item/city_item_view.dart';
import '../components/dropdown_state/dropdown_state_view.dart';

abstract class InvoiceAddressSearchViewModelProtocol extends ChangeNotifier {
  bool get isLoading;
  DropdownStateViewModelProtocol get dropdownStateViewModel;
  List<CityItemViewModelProtocol> get citiesItemsViewModels;

  void updateCity(String? city);
}

class InvoiceAddressSearchView extends StatelessWidget {
  final InvoiceAddressSearchViewModelProtocol viewModel;

  const InvoiceAddressSearchView({super.key, required this.viewModel});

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

            return Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 32),
                  Text(
                    l10n.invoiceAddressSearchInformLocalLabel,
                    style: AppFonts.golosTextSemiBold(16, AppColors.black),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    l10n.invoiceAddressSearchStateSelectionLabel,
                    style: AppFonts.golosTextSemiBold(16, AppColors.black),
                  ),
                  const SizedBox(height: 28),
                  DropdownStateView(viewModel: viewModel.dropdownStateViewModel),
                  const SizedBox(height: 24),
                  Text(
                    l10n.invoiceAddressSearchCitySelectionLabel,
                    style: AppFonts.golosTextSemiBold(16, AppColors.black),
                  ),
                  const SizedBox(height: 28),
                  SearchTextInput(
                    onChanged: viewModel.updateCity,
                    hintText: l10n.invoiceAddressSearchInputTitle,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 32, bottom: 12),
                    child: Text(
                      l10n.invoiceAddressSearchListOfCitiesLabel,
                      style: AppFonts.golosTextMedium(16, AppColors.grey),
                    ),
                  ),
                  ..._selectListViewWidget(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  List<Widget> _selectListViewWidget() {
    final l10n = Localize.instance.l10n;

    if (viewModel.citiesItemsViewModels.isEmpty) {
      return [Expanded(child: TextPlaceholder(title: l10n.defaultEmptyLabel))];
    }

    return viewModel.citiesItemsViewModels.map((viewModel) => CityItemView(viewModel: viewModel)).toList();
  }
}
