import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/button.dart';
import '../../../../../../design-system/ui/checkbox/checkbox.dart';
import '../../../../../../design-system/ui/gradient_background/gradient_background.dart';
import '../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
import '../../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../../support/extensions/router_page_up_transition_extension.dart';
import '../../../../../../support/placeholders/loading_placeholder.dart';
import '../../../../../../support/utils/constants.dart';
import '../../../../../scheduling/di/scheduling_factory.dart';
import '../../../ui/onboarding_header_widget.dart';
import '../../../ui/onboarding_help_button.dart';
import '../../domain/models/legal_person.dart';
import '../view_models/legal_resume_viewmodel.dart';
import 'address/address_type_screen.dart';
import 'address/select_virtual_address_confirmation_screen.dart';
import 'trading_name_screen.dart';
import 'widgets/legal_resume_select_city_widget.dart';
import 'partners_screen.dart';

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
    viewModel = Provider.of<LegalResumeViewModel>(context, listen: false);

    viewModel.loadCommand.addListener(_listenable);
    viewModel.loadCitiesCommand.addListener(_listenableCities);
    viewModel.saveCommand.addListener(_listenableSave);
    viewModel.loadCommand.execute();
  }

  void _listenable() {
    if (viewModel.loadCommand.isFailure) {
      showDefaultBottomSheet(
        title: 'Erro ao carregar os dados',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
        onTapCancelButton: () {
          Navigator.pop(context);
        },
      );
    }

    if (viewModel.loadCommand.isSuccess) {
      viewModel.loadCitiesCommand.execute(
        viewModel.legalPerson.enterpriseOpeningAddress.state,
        viewModel.legalPerson.enterpriseOpeningAddress.city,
      );
    }
  }

  void _listenableCities() {
    if (viewModel.loadCitiesCommand.isFailure) {
      showDefaultBottomSheet(
        title: 'Erro ao carregar as cidades',
      );
    }
  }

  void _listenableSave() {
    if (viewModel.saveCommand.isFailure) {
      showDefaultBottomSheet(
        title: 'Erro ao salvar os dados',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
        onTapCancelButton: () {
          Navigator.pop(context);
        },
      );
    }

    if (viewModel.saveCommand.isSuccess) {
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
      backgroundColor: Tokens.colors.neutralDark.s50,
      appBar: OnboardingHeaderWidget(
        backgroundColor: Tokens.colors.darkBackground.s500,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Tokens.colors.lightBackground.s500,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: OnboardingHelpButton(),
          )
        ],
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

              return ListView(
                children: [
                  Flex(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    direction: Axis.vertical,
                    children: [
                      Container(
                          padding: EdgeInsets.fromLTRB(
                            Tokens.spacing.s16,
                            Tokens.spacing.s16,
                            Tokens.spacing.s16,
                            Tokens.spacing.s24,
                          ),
                          color: Tokens.colors.darkBackground.s500,
                          child: GradientBackground(
                            child: Column(
                              children: [
                                Text(
                                  'Aqui estão os dados para abertura da sua empresa',
                                  style:
                                      Tokens.typography.display01Bold.copyWith(
                                    color: Tokens.colors.neutralLight.s500,
                                  ),
                                ),
                                SizedBox(height: Tokens.spacing.s4),
                                Text(
                                  'É só revisar e confirmar se está tudo certo para solicitarmos a abertura da sua empresa.',
                                  style: Tokens.typography.paragraph01Regular
                                      .copyWith(
                                    color: Tokens.colors.neutralLight.s600,
                                  ),
                                ),
                              ],
                            ),
                          )),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: Tokens.spacing.s16,
                          vertical: Tokens.spacing.s20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Local de abertura da empresa',
                              style: Tokens.typography.heading02Medium.copyWith(
                                color: Tokens.colors.neutral.s900,
                              ),
                            ),
                            SizedBox(height: Tokens.spacing.s12),
                            InputInfoCard(
                              children: [
                                LegalResumeSelectCityWidget(
                                  title: viewModel.enterpriseOpeningAddress,
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      '/onboarding/legal_person/legal_resume/edit_enterprise_address',
                                    );
                                  },
                                ),
                              ],
                            ),
                            SizedBox(height: Tokens.spacing.s24),
                            Text(
                              'Dados da empresa',
                              style: Tokens.typography.heading02Medium.copyWith(
                                color: Tokens.colors.neutral.s900,
                              ),
                            ),
                            SizedBox(height: Tokens.spacing.s12),
                            InputInfoCard(
                              rows: [
                                InputInfoRow(
                                  label: 'Nome fantasia',
                                  value: viewModel.enterpriseTradingName,
                                  onTap: () {
                                    Navigator.of(context).push(
                                      context.createPageUpTransition(
                                        const TradingNameScreen(),
                                      ),
                                    );
                                  },
                                  subText:
                                      'Nome empresarial: ${viewModel.enterpriseLegalName}',
                                ),
                                _renderAddressTypeTag(
                                  viewModel.enterpriseAddressType,
                                  () {
                                    Navigator.of(context).push(
                                      context.createPageUpTransition(
                                        const AddressTypeScreen(),
                                      ),
                                    );
                                  },
                                ),
                                InputInfoRow(
                                  label: 'Sócios',
                                  value: _renderPartnersTag(
                                    viewModel.hasOtherPartners,
                                  ),
                                  onTap: () {
                                    Navigator.of(context).push(
                                      context.createPageUpTransition(
                                        const PartnersScreen(),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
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
                            )
                          ],
                        ),
                      )
                    ],
                  )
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
            listenable: Listenable.merge(
              [
                viewModel.loadCommand,
                viewModel.saveCommand,
              ],
            ),
            builder: (context, child) {
              return ButtonWidget(
                text: 'Confirmar dados e enviar',
                variant: ButtonVariant.success,
                onPressed: () {
                  final hasPendingVirtualContract =
                      !viewModel.legalPerson.hasAcceptedVirtualAddressCaveo &&
                          viewModel.enterpriseAddressType ==
                              EnterpriseAddressType.virtualCaveo;

                  if (hasPendingVirtualContract) {
                    Navigator.of(context).push(
                      context.createPageUpTransition(
                        const SelectVirtualAddressConfirmationScreen(),
                      ),
                    );

                    return;
                  }

                  viewModel.saveCommand.execute();
                },
                isLoading: viewModel.loadCommand.isRunning ||
                    viewModel.saveCommand.isRunning,
                isDisabled: viewModel.loadCommand.isRunning ||
                    viewModel.saveCommand.isRunning ||
                    hasAcceptedTerms == false,
              );
            },
          ),
        ),
      ),
    );
  }

  InputInfoRow _renderAddressTypeTag(
    EnterpriseAddressType enterpriseAddressType,
    void Function() onTap,
  ) {
    switch (enterpriseAddressType) {
      case EnterpriseAddressType.virtualCaveo:
        return InputInfoRow(
          label: 'Tipo de endereço',
          value: 'Endereço Virtual Caveo',
          onTap: onTap,
          tag: 'GRÁTIS POR 1 ANO',
          subText: 'R\$ 73,00/mês após período de 1 ano',
        );
      case EnterpriseAddressType.physical:
        return InputInfoRow(
          label: 'Tipo de endereço',
          value: 'Endereço próprio',
          onTap: onTap,
        );
    }
  }

  String _renderPartnersTag(bool hasOtherPartners) {
    switch (hasOtherPartners) {
      case true:
        return 'Mais de um sócio';
      case false:
        return 'Não há outros sócios';
    }
  }
}
