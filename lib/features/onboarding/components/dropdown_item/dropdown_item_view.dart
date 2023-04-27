import 'package:flutter/material.dart';

import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/application_typography.dart';
import '../../../../support/utils/localize.dart';
import '../form_text_field.dart';

abstract class DropdownItemViewModelProtocol with ChangeNotifier {
  bool get hasDropdownArea;
  int get stateListLenght;
  TextEditingController get textEditingController;

  String stateName(int stateIndex);
  void changeState(int stateIndex);
  void changeDropdownArea(bool hasDropdown);
  void filterInput(String searchQuery);
}

class DropdownItemView extends StatelessWidget {
  final DropdownItemViewModelProtocol viewModel;

  const DropdownItemView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Focus(
      onFocusChange: viewModel.changeDropdownArea,
      child: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return Column(
            children: [
              FormTextField(
                controller: viewModel.textEditingController,
                onChange: viewModel.filterInput,
                hintText: l10n.dropdownItemStateSelectInputHint,
              ),
              const SizedBox(height: 20),
              _selectDropdownWidget(),
            ],
          );
        },
      ),
    );
  }

  Widget _selectDropdownWidget() {
    if (!viewModel.hasDropdownArea) const SizedBox.shrink();

    return Container(
      height: 250,
      decoration: BoxDecoration(
        color: ApplicationColors.white,
        boxShadow: [
          BoxShadow(
            color: ApplicationColors.grey.withOpacity(0.2),
            spreadRadius: 5,
            blurRadius: 7,
          ),
        ],
      ),
      child: _selectSearchAreaWidget(),
    );
  }

  Widget _selectSearchAreaWidget() {
    final l10n = Localize.instance.l10n;

    if (viewModel.stateListLenght == 0) {
      return Center(
        child: Text(
          l10n.dropdownItemNotFoundLabel,
          style: ApplicationTypography.poppinsMedium(14, ApplicationColors.darkGrey02),
        ),
      );
    }

    return Scrollbar(
      trackVisibility: true,
      child: ListView.builder(
        itemCount: viewModel.stateListLenght,
        itemBuilder: (_, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: InkWell(
              onTap: () => viewModel.changeState(index),
              child: Text(
                viewModel.stateName(index),
                style: ApplicationTypography.poppinsMedium(14, ApplicationColors.darkGrey02),
              ),
            ),
          );
        },
      ),
    );
  }
}
