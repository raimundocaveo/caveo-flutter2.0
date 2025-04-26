import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/button.dart';
import '../../../../../../design-system/ui/checkbox/checkbox.dart';
import '../../../../../../design-system/ui/input_info/input_info_card_widget.dart';
import '../../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../../support/placeholders/loading_placeholder.dart';
import '../../../../../../support/utils/constants.dart';
import '../../../ui/onboarding_header_widget.dart';
import '../../../ui/onboarding_help_button.dart';
import '../domain/models/company_registration_model.dart';
import '../domain/models/company_registration_notifier.dart';
import '../view_models/review_company_data_viewmodel.dart';
import 'review_company_select_city_widget.dart';

class ReviewCompanyDataScreen extends StatefulWidget {
  const ReviewCompanyDataScreen({super.key});

  @override
  State<ReviewCompanyDataScreen> createState() =>
      _ReviewCompanyDataScreenState();
}

class _ReviewCompanyDataScreenState extends State<ReviewCompanyDataScreen> {
  late ReviewCompanyDataViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = Provider.of<ReviewCompanyDataViewModel>(context, listen: false);
    viewModel.loadCommand.addListener(_listenable);
    viewModel.onConfirmCommand.addListener(_listenableOnConfirmCommand);
    viewModel.onEditOpeningAddressCommand.addListener(
      _listenableOnEditOpeningAddressCommand,
    );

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
  }

  void _listenableOnEditOpeningAddressCommand() {
    if (viewModel.onEditOpeningAddressCommand.isFailure) {
      showDefaultBottomSheet(
        title: 'Erro ao editar o endereço de abertura da empresa',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
      );
    }
  }

  void _listenableOnConfirmCommand() {
    if (viewModel.onConfirmCommand.isFailure) {
      showDefaultBottomSheet(
        title: 'Erro ao enviar os dados',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
      );
    }
  }

  @override
  void dispose() {
    viewModel.loadCommand.removeListener(_listenable);
    viewModel.onConfirmCommand.removeListener(_listenableOnConfirmCommand);
    viewModel.onEditOpeningAddressCommand.removeListener(
      _listenableOnEditOpeningAddressCommand,
    );
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ReviewCompanyDataViewModel>();

    final companyRegistrationNotifier =
        context.watch<CompanyRegistrationNotifier>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: OnboardingHeaderWidget(
        backgroundColor: Tokens.colors.neutral.s50,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Tokens.colors.brand.s800,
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
                        color: Tokens.colors.neutral.s50,
                        child: Column(
                          children: [
                            Text(
                              'Aqui estão os dados para abertura da sua empresa',
                              style: Tokens.typography.display01Bold.copyWith(
                                color: Tokens.colors.brand.s900,
                              ),
                            ),
                            SizedBox(height: Tokens.spacing.s4),
                            Text(
                              'É só revisar e confirmar se está tudo certo para solicitarmos a abertura da sua empresa.',
                              style:
                                  Tokens.typography.paragraph01Regular.copyWith(
                                color: Tokens.colors.neutral.s600,
                              ),
                            ),
                          ],
                        ),
                      ),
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
                                ReviewCompanySelectCityWidget(
                                  title: companyRegistrationNotifier
                                      .model.openingAddressState,
                                  onTap: viewModel
                                      .onEditOpeningAddressCommand.execute,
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
                                  label: 'Nome da empresa',
                                  value: companyRegistrationNotifier
                                      .model.enterpriseLegalName,
                                  onTap: () {},
                                  subText:
                                      '${companyRegistrationNotifier.model.enterpriseLegalName} LTDA.',
                                ),
                                _renderAddressTypeTag(
                                  companyRegistrationNotifier
                                      .model.enterpriseAddressType,
                                ),
                                InputInfoRow(
                                  label: 'Sócios',
                                  value: _renderPartnersTag(
                                    companyRegistrationNotifier
                                        .model.hasOtherPartners,
                                  ),
                                  onTap: () {},
                                ),
                              ],
                            ),
                            SizedBox(height: Tokens.spacing.s24),
                            CheckboxWidget(
                              isChecked: companyRegistrationNotifier
                                  .model.hasConfirmedTerms,
                              text:
                                  'Declaro que li e confirmo que os dados de abertura da empresa informados acima estão corretos.',
                              onChanged: (value) {
                                companyRegistrationNotifier
                                    .updateHasConfirmedTerms(value ?? false);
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
            listenable: viewModel.onConfirmCommand,
            builder: (context, child) {
              return ButtonWidget(
                text: 'Confirmar dados e enviar',
                variant: ButtonVariant.success,
                onPressed: viewModel.onConfirmCommand.execute,
                isLoading: viewModel.onConfirmCommand.isRunning,
                isDisabled:
                    !companyRegistrationNotifier.model.hasConfirmedTerms ||
                        viewModel.onConfirmCommand.isRunning,
              );
            },
          ),
        ),
      ),
    );
  }

  InputInfoRow _renderAddressTypeTag(
      EnterpriseAddressType enterpriseAddressType) {
    switch (enterpriseAddressType) {
      case EnterpriseAddressType.virtualCaveo:
        return InputInfoRow(
          label: 'Tipo de endereço',
          value: 'Endereço Virtual Caveo',
          onTap: () {},
          tag: 'GRÁTIS POR 1 ANO',
          subText: 'R\$ 73,00/mês após período de 1 ano',
        );
      case EnterpriseAddressType.physical:
        return InputInfoRow(
          label: 'Tipo de endereço',
          value: 'Endereço próprio',
          onTap: () {},
        );
    }
  }

  String _renderPartnersTag(bool hasOtherPartners) {
    switch (hasOtherPartners) {
      case true:
        return 'Um ou mais sócios';
      case false:
        return 'Não há outros sócios';
    }
  }
}
