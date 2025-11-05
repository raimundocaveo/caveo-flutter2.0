import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/button.dart';
import '../../../../../../design-system/ui/checkbox/checkbox.dart';
import '../../../../../../design-system/ui/gradient_background/gradient_background.dart';
import '../../../../../../shared/services/logger/logger.dart';
import '../../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../../../support/placeholders/loading_placeholder.dart';
import '../../../../../../support/utils/constants.dart';
import '../../../../../../support/utils/event_trigger.dart';
import '../../../../../scheduling/di/scheduling_factory.dart';
import '../../../ui/onboarding_header_widget.dart';
import '../../../ui/onboarding_help_button.dart';
import '../../domain/models/legal_person.dart';
import '../view_models/legal_resume_viewmodel.dart';
import 'address/select_virtual_address_confirmation_screen.dart';
import 'widgets/legal_resume_enterprise_data_widget.dart';
import 'widgets/legal_resume_enterprise_opening_address_widget.dart';
import 'widgets/legal_resume_title_widget.dart';

class LegalResumeScreen extends StatefulWidget {
  const LegalResumeScreen({super.key});

  @override
  State<LegalResumeScreen> createState() => _LegalResumeScreenState();
}

class _LegalResumeScreenState extends State<LegalResumeScreen> {
  late LegalResumeViewModel viewModel;
  bool hasAcceptedTerms = false;

  @override
  void initState() {
    super.initState();

    LoggerService.info(
      'Tela de resumo legal da empresa inicializada',
      metadata: const LoggerMetadata(
        resource: 'LegalResumeScreenV2',
        additionalData: {'action': 'screen_init'},
      ),
    );

    viewModel = Provider.of<LegalResumeViewModel>(context, listen: false);

    viewModel.loadCommand.addListener(_listenable);
    viewModel.loadCitiesCommand.addListener(_listenableCities);
    viewModel.saveCommand.addListener(_listenableSave);
    viewModel.loadCommand.execute();
    EventTrigger.triggerEvent(event: Event.visualizouRevisaoDadosEmpresa);
  }

  void _listenable() {
    if (viewModel.loadCommand.value.isFailure) {
      LoggerService.error(
        'Erro ao carregar dados do resumo legal',
        metadata: const LoggerMetadata(
          resource: 'LegalResumeScreenV2',
          additionalData: {'action': 'load_legal_data'},
        ),
      );

      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao carregar os dados',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
        onTapCancelButton: () {
          context.pop();
        },
      );
    }

    if (viewModel.loadCommand.value.isSuccess) {
      LoggerService.info(
        'Dados do resumo legal carregados com sucesso',
        metadata: const LoggerMetadata(
          resource: 'LegalResumeScreenV2',
          additionalData: {'action': 'load_legal_data'},
        ),
      );

      viewModel.loadCitiesCommand.execute(
        viewModel.legalPerson.enterpriseOpeningAddress.state,
        viewModel.legalPerson.enterpriseOpeningAddress.city,
      );
    }
  }

  void _listenableCities() {
    if (viewModel.loadCitiesCommand.value.isFailure) {
      LoggerService.error(
        'Erro ao carregar cidades no resumo legal',
        metadata: const LoggerMetadata(
          resource: 'LegalResumeScreenV2',
          additionalData: {'action': 'load_cities'},
        ),
      );

      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao carregar as cidades',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
        onTapCancelButton: () {
          context.pop();
        },
      );
    } else if (viewModel.loadCitiesCommand.value.isSuccess) {
      LoggerService.info(
        'Cidades carregadas com sucesso no resumo legal',
        metadata: const LoggerMetadata(
          resource: 'LegalResumeScreenV2',
          additionalData: {'action': 'load_cities'},
        ),
      );
    }
  }

  void _listenableSave() {
    if (viewModel.saveCommand.value.isFailure) {
      LoggerService.error(
        'Erro ao salvar dados do resumo legal',
        metadata: const LoggerMetadata(
          resource: 'LegalResumeScreenV2',
          additionalData: {'action': 'save_legal_data'},
        ),
      );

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

    if (viewModel.saveCommand.value.isSuccess) {
      LoggerService.info(
        'Dados do resumo legal salvos com sucesso',
        metadata: const LoggerMetadata(
          resource: 'LegalResumeScreenV2',
          additionalData: {'action': 'save_legal_data'},
          response: {'next_route': SchedulingFactory.schedulingHomeRoute},
        ),
      );

      Navigator.pushNamedAndRemoveUntil(
        context,
        SchedulingFactory.schedulingHomeRoute,
        (route) => false,
      );
    }
  }

  @override
  void dispose() {
    viewModel.loadCommand.removeListener(_listenable);
    viewModel.loadCitiesCommand.removeListener(_listenableCities);
    viewModel.saveCommand.removeListener(_listenableSave);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LegalResumeViewModel>();

    return Scaffold(
      backgroundColor: Tokens.colors.darkBackground.s500,
      appBar: OnboardingHeaderWidget(
        backgroundColor: Tokens.colors.darkBackground.s500,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Tokens.colors.lightBackground.s500,
          onPressed: () {
            context.pop();
          },
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: OnboardingHelpButton(
              textColor: Tokens.colors.lightBackground.s500,
              iconColor: Tokens.colors.lightBackground.s500,
            ),
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      extendBody: true,
      body: SafeArea(
        minimum: EdgeInsets.only(bottom: Tokens.spacing.s24),
        child: RefreshIndicator(
          onRefresh: viewModel.loadCommand.execute,
          child: AnimatedBuilder(
            animation: viewModel.loadCommand,
            builder: (context, child) {
              if (viewModel.loadCommand.value.isRunning) {
                return const LoadingPlaceholder();
              }

              return ListView(
                children: [
                  Flex(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    direction: Axis.vertical,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: Tokens.spacing.s16,
                        ),
                        child: GradientBackground(
                          child: Column(
                            children: [
                              const LegalResumeTitle(),
                              SizedBox(height: Tokens.spacing.s24),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        decoration: const BoxDecoration(color: Colors.white),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Column(
                            children: [
                              const EnterpriseOpeningAddress(),
                              const EnterpriseData(),
                              SizedBox(height: Tokens.spacing.s24),
                              CheckboxWidget(
                                isChecked: hasAcceptedTerms,
                                text:
                                    'Declaro que li e confirmo que os dados de abertura da empresa informados acima estão corretos.',
                                onChanged: (value) {
                                  setState(() {
                                    hasAcceptedTerms = !hasAcceptedTerms;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: AnimatedBuilder(
        animation: viewModel.loadCommand,
        builder: (context, child) {
          return viewModel.loadCommand.value.isRunning
              ? const SizedBox.shrink()
              : _buildBottomBar(viewModel);
        },
      ),
    );
  }

  Widget _buildBottomBar(LegalResumeViewModel viewModel) {
    return Container(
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
            viewModel.saveCommand,
          ]),
          builder: (context, child) {
            return ButtonWidget(
              text: 'Confirmar dados e enviar',
              onPressed: () {
                final hasPendingVirtualContract =
                    !viewModel.legalPerson.hasAcceptedVirtualAddressCaveo &&
                    viewModel.enterpriseAddressType ==
                        EnterpriseAddressType.virtualCaveo;

                if (hasPendingVirtualContract) {
                  Navigator.push(context, 
                    context.createPageUpTransition(
                      const SelectVirtualAddressConfirmationScreen(),
                    ),
                  );

                  return;
                }

                viewModel.saveCommand.execute();
              },
              isLoading:
                  viewModel.loadCommand.value.isRunning ||
                  viewModel.saveCommand.value.isRunning,
              isDisabled:
                  viewModel.loadCommand.value.isRunning ||
                  viewModel.saveCommand.value.isRunning ||
                  hasAcceptedTerms == false,
            );
          },
        ),
      ),
    );
  }
}
