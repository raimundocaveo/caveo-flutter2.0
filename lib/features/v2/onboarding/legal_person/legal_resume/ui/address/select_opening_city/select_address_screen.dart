import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import '../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../../../../support/placeholders/loading_placeholder.dart';
import '../../../../../../../../support/utils/constants.dart';
import '../../../../../data/models/get_opening_cities_response.dart';
import '../../../../../ui/onboarding_header_widget.dart';
import '../../../../domain/models/legal_person.dart';
import '../../../data/exceptions/not_supported_city_exception.dart';
import '../../../data/exceptions/not_supported_city_with_priority_exception.dart';
import '../../../data/exceptions/not_supported_state_exception.dart';
import '../../../view_models/legal_resume_viewmodel.dart';
import 'widgets/cities_list_view.dart';
import 'widgets/not_supported_city_bottom_sheet.dart';
import 'widgets/not_supported_city_with_priority_bottom_sheet.dart';
import 'widgets/not_supported_state_bottom_sheet.dart';

class SelectOpeningCityScreen extends StatefulWidget {
  const SelectOpeningCityScreen({super.key});

  @override
  State<SelectOpeningCityScreen> createState() =>
      _SelectOpeningCityScreenState();
}

class _Address {
  String city;
  String state;
  String cityId;
  String stateId;
  PropertyType propertyType;

  _Address({
    required this.city,
    required this.state,
    required this.cityId,
    required this.stateId,
    required this.propertyType,
  });
}

class _SelectOpeningCityScreenState extends State<SelectOpeningCityScreen> {
  late LegalResumeViewModel viewModel;
  Timer? _debounceTimer;
  _Address selectedCity = _Address(
    city: '',
    state: '',
    cityId: '',
    stateId: '',
    propertyType: PropertyType.coworking,
  );

  final TextEditingController _cityController = TextEditingController();

  @override
  void initState() {
    super.initState();

    viewModel = Provider.of<LegalResumeViewModel>(
      context,
      listen: false,
    );

    viewModel.editOpeningAddressCommand.addListener(_listenable);
    _cityController.text =
        viewModel.legalPerson.enterpriseOpeningAddress.city ?? '-';
  }

  void _listenable() {
    if (viewModel.editOpeningAddressCommand.value.isSuccess) {
      viewModel.updateEnterpriseOpeningAddress(EnterpriseAddress(
        addressType: viewModel.legalPerson.enterpriseOpeningAddress.addressType,
        isResidentialAvailable:
            selectedCity.propertyType != PropertyType.coworking,
        city: selectedCity.city,
        state: selectedCity.state,
        street: '',
        number: '',
        neighborhood: '',
        zipCode: '',
        complement: '',
      ));
      context.pop();
    }

    if (viewModel.editOpeningAddressCommand.value.isFailure) {
      final result =
          viewModel.editOpeningAddressCommand.value as FailureCommand;

      if (result.error is NotSupportedCityWithPriorityException) {
        final error = result.error as NotSupportedCityWithPriorityException;

        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) {
            return NotSupportedCityWithPriorityBottomSheet(
              state: error.state,
              priorityCity: error.priorityCity,
            );
          },
        );

        return;
      }

      if (result.error is NotSupportedStateException) {
        final error = result.error as NotSupportedStateException;

        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) {
            return NotSupportedStateBottomSheet(
              state: error.state,
            );
          },
        );

        return;
      }

      if (result.error is NotSupportedCityException) {
        final error = result.error as NotSupportedCityException;

        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) {
            return NotSupportedCityBottomSheet(
              state: error.state,
              capitalCity: error.capitalCity,
            );
          },
        );

        return;
      }

      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao salvar os dados',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
        onTapCancelButton: () {
          context.pop();
        },
      );
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    viewModel.editOpeningAddressCommand.removeListener(_listenable);
    super.dispose();
    selectedCity = _Address(
      city: '',
      state: '',
      cityId: '',
      stateId: '',
      propertyType: PropertyType.coworking,
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LegalResumeViewModel>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: OnboardingHeaderWidget(
        title: Text(
          'Local abertura da empresa',
          style: Tokens.typography.heading02Bold.copyWith(
            color: Tokens.colors.neutral.s900,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Tokens.colors.brand.s800,
          onPressed: () {
            context.pop();
          },
        ),
      ),
      extendBodyBehindAppBar: true,
      extendBody: true,
      body: SafeArea(
        minimum: EdgeInsets.only(
          bottom: Tokens.spacing.s24,
        ),
        child: RefreshIndicator(
          onRefresh: viewModel.loadCommand.execute,
          child: AnimatedBuilder(
            animation: Listenable.merge([
              viewModel.loadCommand,
              viewModel.loadCitiesCommand,
            ]),
            builder: (context, child) {
              if (viewModel.loadCommand.value.isRunning) {
                return const LoadingPlaceholder();
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.all(Tokens.spacing.s16),
                    child: OutlineTextInput(
                      controller: _cityController,
                      hintText: 'Buscar por cidade',
                      leftIcon: const Icon(Icons.search),
                      rightIcon: const Icon(Icons.close_outlined),
                      onTapIcon: () {
                        _cityController.clear();
                        viewModel.updateCities([]);
                      },
                      onChanged: (value) {
                        if (_debounceTimer?.isActive ?? false) {
                          _debounceTimer!.cancel();
                        }

                        _debounceTimer = Timer(
                            const Duration(milliseconds: 500),
                            () => updateCitiesList(viewModel));
                      },
                    ),
                  ),
                  Expanded(
                    child: Builder(builder: (context) {
                      if (viewModel.loadCitiesCommand.value.isRunning) {
                        return const LoadingPlaceholder();
                      }

                      return CitiesListView(
                        cities: viewModel.cities,
                        selectedCity: selectedCity.cityId,
                        onCityTap: (city) {
                          setState(() {
                            selectedCity = _Address(
                              city: city.name,
                              state: city.state.uf,
                              cityId: city.id.toString(),
                              stateId: city.state.id.toString(),
                              propertyType:
                                  city.addressType ?? PropertyType.coworking,
                            );
                          });
                        },
                      );
                    }),
                  ),
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        width: double.infinity,
        padding: EdgeInsets.zero,
        child: SafeArea(
          minimum: EdgeInsets.only(
            left: Tokens.spacing.s16,
            right: Tokens.spacing.s16,
            top: Tokens.spacing.s16,
            bottom: Tokens.spacing.s24,
          ),
          child: ListenableBuilder(
            listenable: Listenable.merge([
              viewModel.loadCommand,
              viewModel.editOpeningAddressCommand,
            ]),
            builder: (context, child) {
              return ButtonWidget(
                text: 'Confirmar dados e enviar',
                onPressed: () {
                  viewModel.editOpeningAddressCommand
                      .execute(selectedCity.cityId);
                },
                isLoading: viewModel.editOpeningAddressCommand.value.isRunning,
                isDisabled: viewModel.editOpeningAddressCommand.value.isRunning,
              );
            },
          ),
        ),
      ),
    );
  }

  void updateCitiesList(LegalResumeViewModel viewModel) {
    final trimmedValue = _cityController.text.trim();
    _cityController.text = trimmedValue;
    viewModel.loadCitiesCommand.execute(null, _cityController.text);
  }
}
