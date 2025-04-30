import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import '../../../../../../../../design-system/tokens.dart';
import '../../../../../../../../design-system/ui/button.dart';
import '../../../../../../../../design-system/ui/text_input/outline_text_input.dart';
import '../../../../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../../../../support/placeholders/loading_placeholder.dart';
import '../../../../../../../../support/utils/constants.dart';
import '../../../../../ui/onboarding_header_widget.dart';
import '../../../../domain/models/legal_person.dart';
import '../../../data/exceptions/not_supported_city_exception.dart';
import '../../../data/exceptions/not_supported_state_exception.dart';
import '../../../view_models/legal_resume_viewmodel.dart';
import 'widgets/cities_list_view.dart';
import 'widgets/not_supported_city_bottom_sheet.dart';
import 'widgets/not_supported_state_bottom_sheet.dart';

class SelectOpeningCityScreen extends StatefulWidget {
  const SelectOpeningCityScreen({super.key});

  @override
  State<SelectOpeningCityScreen> createState() =>
      _SelectOpeningCityScreenState();
}

class _SelectOpeningCityScreenState extends State<SelectOpeningCityScreen> {
  late LegalResumeViewModel viewModel;

  @override
  void initState() {
    super.initState();

    viewModel = Provider.of<LegalResumeViewModel>(
      context,
      listen: false,
    );

    viewModel.editOpeningAddressCommand.addListener(_listenable);
  }

  void _listenable() {
    if (viewModel.editOpeningAddressCommand.isSuccess) {
      Navigator.pop(context);
    }

    if (viewModel.editOpeningAddressCommand.isFailure) {
      final result =
          viewModel.editOpeningAddressCommand.value as FailureCommand;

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
            );
          },
        );

        return;
      }

      showDefaultBottomSheet(
        title: 'Erro ao salvar os dados',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
        onTapCancelButton: () {
          Navigator.pop(context);
        },
      );
    }
  }

  @override
  void dispose() {
    viewModel.editOpeningAddressCommand.removeListener(_listenable);
    super.dispose();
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
            Navigator.pop(context);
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
            animation: viewModel.loadCommand,
            builder: (context, child) {
              if (viewModel.loadCommand.isRunning) {
                return const LoadingPlaceholder();
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.all(Tokens.spacing.s16),
                    child: OutlineTextInput(
                      hintText: 'Buscar por cidade',
                      rightIcon: const Icon(Icons.search),
                      onChanged: (value) {},
                    ),
                  ),
                  Expanded(
                    child: CitiesListView(
                      cities: viewModel.cities,
                      selectedCity:
                          viewModel.legalPerson.enterpriseOpeningAddress.city,
                      onCityTap: (city) {
                        viewModel.updateEnterpriseOpeningAddress(
                          EnterpriseAddress(
                            city: city.name,
                            state: city.state.name,
                            street: '',
                            number: '',
                            neighborhood: '',
                            zipCode: '',
                            complement: '',
                          ),
                        );
                      },
                    ),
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
                variant: ButtonVariant.success,
                onPressed: viewModel.editOpeningAddressCommand.execute,
                isLoading: viewModel.editOpeningAddressCommand.isRunning,
                isDisabled: viewModel.editOpeningAddressCommand.isRunning,
              );
            },
          ),
        ),
      ),
    );
  }
}
