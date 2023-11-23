import 'package:flutter/material.dart';

import '../../../support/components/default_dropdown_field.dart';
import '../../../support/components/default_text_form_field.dart';
import '../../../support/enums/brazilian_states.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';

abstract class AddressFormViewModelProtocol extends ChangeNotifier {
  String get city;
  String get state;
  String get street;
  String get neighborhood;
  String? get cityErrorText;
  String? get stateErrorText;
  String? get streetErrorText;
  String? get neighborhoodErrorText;

  void updateCity(String? city);
  void updateState(String? state);
  void updateStreet(String? street);
  void updateNeighborhood(String? neighborhood);
}

class AddressFormView extends StatelessWidget {
  final AddressFormViewModelProtocol viewModel;

  const AddressFormView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return SingleChildScrollView(
      child: ListenableBuilder(
        listenable: viewModel,
        builder: (_, __) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              Text(
                l10n.addressFormViewDataAddressLabel,
                style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey04),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 132,
                child: DefaultTextFormField(
                  initialValue: viewModel.neighborhood,
                  onChange: viewModel.updateNeighborhood,
                  errorText: viewModel.neighborhoodErrorText,
                  hintText: l10n.addressFormViewNeighborhoodInputHint,
                ),
              ),
              SizedBox(
                height: 132,
                child: DefaultTextFormField(
                  initialValue: viewModel.city,
                  onChange: viewModel.updateCity,
                  errorText: viewModel.cityErrorText,
                  hintText: l10n.addressFormViewCityInputHint,
                ),
              ),
              DefaultDropdownField(
                initialValue: viewModel.state,
                onChanged: viewModel.updateState,
                label: l10n.addressFormViewStateInputHint,
                items: BrazilianStates.getStateAcronyms(),
              ),
              SizedBox(
                height: 132,
                child: DefaultTextFormField(
                  initialValue: viewModel.street,
                  onChange: viewModel.updateStreet,
                  errorText: viewModel.streetErrorText,
                  hintText: l10n.addressFormViewStreetInputHint,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
