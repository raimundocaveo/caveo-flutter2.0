import 'package:flutter/material.dart';

import '../../../../support/styles/application_colors.dart';
import '../../../../support/styles/application_typography.dart';
import '../form_text_field.dart';

abstract class DropdownItemViewModelProtocol extends ChangeNotifier {
  int get listStateLenght;
  bool get showArea;
  TextEditingController get controller;

  String stateName(int index);
  void changeState(String state);
  void changeDropDownArea(bool value);
  void filterInput(String searchQuery);
}

class DropdownItemView extends StatelessWidget {
  final DropdownItemViewModelProtocol viewModel;

  const DropdownItemView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: viewModel.changeDropDownArea,
      child: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return Column(
            children: [
              FormTextField(
                controller: viewModel.controller,
                hintText: 'Informe o estado',
                onChange: viewModel.filterInput,
              ),
              const SizedBox(height: 20),
              viewModel.showArea
                  ? Container(
                      height: 250,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: ApplicationColors.grey.withOpacity(0.2),
                            spreadRadius: 5,
                            blurRadius: 7,
                          ),
                        ],
                      ),
                      child: _selectSearchAreaWidget(),
                    )
                  : const SizedBox.shrink(),
            ],
          );
        },
      ),
    );
  }

  Widget _selectSearchAreaWidget() {
    if (viewModel.listStateLenght == 0) {
      return Center(
        child: Text(
          'Não encontramos sua pesquisa',
          style: ApplicationTypography.poppinsMedium(14, ApplicationColors.darkGrey02),
        ),
      );
    }

    return Scrollbar(
      trackVisibility: true,
      child: ListView.builder(
        itemCount: viewModel.listStateLenght,
        itemBuilder: (_, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: InkWell(
              onTap: () {
                viewModel.changeState(viewModel.stateName(index));
              },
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
