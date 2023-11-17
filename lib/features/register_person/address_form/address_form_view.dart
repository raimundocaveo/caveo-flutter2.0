import 'package:flutter/material.dart';

import '../../../support/components/default_text_form_field.dart';
import '../../../support/enums/brazilian_states.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';

abstract class AddressFormViewModelProtocol extends ChangeNotifier {
  String get street;
  String get neighborhood;
  String get state;
  String get city;

  String? get streetErrorText;
  String? get neighborhoodErrorText;
  String? get cityErrorText;
  String? get stateErrorText;

  void updateStreet(String? street);
  void updateState(String? state);
  void updateNeighborhood(String? neighborhood);
  void updateCity(String? city);
}

class AddressFormView extends StatelessWidget {
  final AddressFormViewModelProtocol viewModel;

  const AddressFormView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              Text(
                'Dados de endereço',
                style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey04),
              ),
              const SizedBox(height: 24),
              SizedBox(
                height: 130,
                child: DefaultTextFormField(
                  onChange: viewModel.updateNeighborhood,
                  initialValue: viewModel.neighborhood,
                  errorText: viewModel.neighborhoodErrorText,
                  hintText: 'Bairro',
                ),
              ),
              SizedBox(
                height: 130,
                child: DefaultTextFormField(
                  onChange: viewModel.updateCity,
                  initialValue: viewModel.city,
                  errorText: viewModel.cityErrorText,
                  hintText: 'Cidade',
                ),
              ),
              Theme(
                data: ThemeData(
                  highlightColor: AppColors.transparent,
                  splashColor: AppColors.transparent,
                ),
                child: SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 20),
                      Text(
                        'Estado',
                        style: AppFonts.golosTextMedium(14, AppColors.greyHight.withOpacity(0.9)),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: viewModel.state,
                        style: AppFonts.golosTextRegular(14, AppColors.darkGrey),
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(32),
                            borderSide: const BorderSide(color: AppColors.lightGrey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(32),
                            borderSide: const BorderSide(color: AppColors.blueHight),
                          ),
                          contentPadding: const EdgeInsets.all(16),
                        ),
                        onChanged: viewModel.updateState,
                        items: BrazilianStates.getStateAcronyms().map<DropdownMenuItem<String>>((value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          viewModel.stateErrorText ?? '',
                          style: AppFonts.golosTextMedium(14, AppColors.red),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 130,
                child: DefaultTextFormField(
                  onChange: viewModel.updateStreet,
                  initialValue: viewModel.street,
                  errorText: viewModel.streetErrorText,
                  hintText: 'Logradouro',
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
