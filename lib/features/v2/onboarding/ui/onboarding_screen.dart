import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../shared/services/logger/logger.dart';
import '../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../support/placeholders/loading_placeholder.dart';
import '../../../../../support/utils/constants.dart';
import '../../../../../support/utils/event_trigger.dart';
import '../../../../../support/utils/svg_viewer.dart';
import '../../../../design-system/ui/button.dart';
import '../../../../support/components/show_terms_modal.dart';
import '../../../../support/extensions/widget_extension.dart';
import '../view_models/onboarding_viewmodel.dart';
import 'onboarding_header_widget.dart';
import 'onboarding_help_button.dart';
import 'onboarding_profile_button.dart';
import 'onboarding_timeline_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late OnboardingViewModel viewModel;

  @override
  void initState() {
    super.initState();

    LoggerService.info(
      'Onboarding V2 screen inicializada',
      metadata: const LoggerMetadata(
        resource: 'OnboardingScreenV2',
        additionalData: {'action': 'screen_init'},
      ),
    );

    viewModel = Provider.of<OnboardingViewModel>(context, listen: false);
    viewModel.loadCommand.addListener(_listenable);
    viewModel.sendDocumentsCommand.addListener(_listenableSendDocuments);
    viewModel.getUserDataCommand.addListener(_listenableGetUserData);
    viewModel.getUserDataCommand.execute();
    viewModel.loadCommand.execute();
    EventTrigger.triggerEvent(event: Event.visualizouEtapasProcessoInicio);
  }

  Future<void> _listenableGetUserData() async {
    if (viewModel.getUserDataCommand.value.isFailure) {
      final exception = viewModel.getUserDataCommand.value as FailureCommand;

      LoggerService.error(
        'Erro ao carregar dados do usuário no onboarding',
        metadata: LoggerMetadata(
          resource: 'OnboardingScreenV2',
          additionalData: {'action': 'get_user_data'},
          response: {'error': exception.error},
        ),
      );

      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao carregar as informações',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: () async => await viewModel.logout(),
        height: 350,
      );
    }

    if (viewModel.getUserDataCommand.value.isSuccess) {
      LoggerService.info(
        'Dados do usuário carregados com sucesso no onboarding',
        metadata: LoggerMetadata(
          resource: 'OnboardingScreenV2',
          userId: viewModel.user?.userId,
          additionalData: {'action': 'get_user_data'},
          response: {
            'user_name': viewModel.user?.name,
            'user_email': viewModel.user?.email,
          },
        ),
      );
    }
  }

  bool _isTermsChecked = false;

  void _listenableSendDocuments() {
    if (viewModel.sendDocumentsCommand.value.isSuccess) {
      final result =
          viewModel.sendDocumentsCommand.value as SuccessCommand<String>;

      LoggerService.info(
        'Documentação enviada com sucesso no onboarding',
        metadata: LoggerMetadata(
          resource: 'OnboardingScreenV2',
          userId: viewModel.user?.userId,
          additionalData: {'action': 'send_documents'},
          response: {
            'next_screen': result.value,
            'current_step': viewModel.onboardingModel.currentStep.toString(),
            'current_answer': viewModel.onboardingModel.currentAnswer
                .toString(),
          },
        ),
      );

      Navigator.of(context).pushNamed(result.value);
    }

    if (viewModel.sendDocumentsCommand.value.isFailure) {
      LoggerService.error(
        'Erro ao enviar documentação no onboarding',
        metadata: LoggerMetadata(
          resource: 'OnboardingScreenV2',
          userId: viewModel.user?.userId,
          additionalData: {'action': 'send_documents'},
          response: {
            'current_step': viewModel.onboardingModel.currentStep.toString(),
            'current_answer': viewModel.onboardingModel.currentAnswer
                .toString(),
          },
        ),
      );

      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao enviar a documentação',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: context.pop,
        height: 350,
      );
    }
  }

  void _listenable() {
    final viewModel = context.read<OnboardingViewModel>();

    if (viewModel.loadCommand.value.isFailure) {
      LoggerService.error(
        'Erro ao carregar informações do onboarding',
        metadata: LoggerMetadata(
          resource: 'OnboardingScreenV2',
          userId: viewModel.user?.userId,
          additionalData: {'action': 'load_onboarding_data'},
        ),
      );

      showDefaultBottomSheet(
        context: context,
        title: 'Erro ao carregar as informações',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: context.pop,
        height: 350,
      );
    } else if (viewModel.loadCommand.value.isSuccess) {
      LoggerService.info(
        'Informações do onboarding carregadas com sucesso',
        metadata: LoggerMetadata(
          resource: 'OnboardingScreenV2',
          userId: viewModel.user?.userId,
          additionalData: {'action': 'load_onboarding_data'},
          response: {
            'current_step': viewModel.onboardingModel.currentStep.toString(),
            'current_answer': viewModel.onboardingModel.currentAnswer
                .toString(),
            'has_banking_term': viewModel.onboardingModel.bankingTerm != null,
          },
        ),
      );
    }
  }

  @override
  void dispose() {
    super.dispose();
    viewModel.loadCommand.removeListener(_listenable);
    viewModel.sendDocumentsCommand.removeListener(_listenableSendDocuments);
    viewModel.getUserDataCommand.removeListener(_listenableGetUserData);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<OnboardingViewModel>();

    return Scaffold(
      appBar: const OnboardingHeaderWidget(
        leading: Padding(
          padding: EdgeInsets.only(left: 16, top: 8, bottom: 8),
          child: OnboardingProfileButton(),
        ),
        title: SvgViewer(
          assetPath: Constants.icCaveoLogoPathGradient,
          height: 35,
          width: 35,
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: OnboardingHelpButton(),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: viewModel.loadCommand.execute,
        child: AnimatedBuilder(
          animation: viewModel.loadCommand,
          builder: (_, _) {
            if (viewModel.loadCommand.value.isRunning) {
              return const LoadingPlaceholder();
            }

            return ListView(
              padding: EdgeInsets.symmetric(vertical: Tokens.spacing.s16),
              children: [
                Padding(
                  padding: EdgeInsets.all(Tokens.spacing.s16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Olá, ${viewModel.user?.name ?? '-'}',
                        style: Tokens.typography.heading02Regular.copyWith(
                          color: Tokens.colors.neutralDark.s400,
                        ),
                      ),
                      SizedBox(height: Tokens.spacing.s4),
                      Text(
                        'Vamos começar a abrir a sua\n'
                        'empresa? Tudo acontece por aqui! É\n'
                        'só seguir os passos abaixo.',
                        style: Tokens.typography.heading01Bold.copyWith(
                          color: Tokens.colors.neutralDark.s500,
                        ),
                      ),
                      SizedBox(height: Tokens.spacing.s24),
                      OnboardingTimelineWidget(
                        currentStep: viewModel.onboardingModel.currentStep,
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s16),
          child: ListenableBuilder(
            listenable: Listenable.merge([
              viewModel.loadCommand,
              viewModel.sendDocumentsCommand,
            ]),
            builder: (_, _) {
              return SafeArea(
                minimum: const EdgeInsets.only(bottom: 14),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: Tokens.spacing.s16,
                      ),
                      child: GestureDetector(
                        onTap: () {
                          LoggerService.info(
                            'Usuário tocou nos termos de abertura',
                            metadata: LoggerMetadata(
                              resource: 'OnboardingScreenV2',
                              userId: viewModel.user?.userId,
                              additionalData: {'action': 'terms_tap'},
                              response: {'new_checked_state': !_isTermsChecked},
                            ),
                          );

                          setState(() {
                            _isTermsChecked = !_isTermsChecked;
                          });
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: Icon(
                                _isTermsChecked
                                    ? Icons.radio_button_checked
                                    : Icons.radio_button_unchecked,
                                color: _isTermsChecked
                                    ? Tokens.colors.brandGreen.s500
                                    : Tokens.colors.neutralDark.s300,
                              ),
                            ),
                            SizedBox(width: Tokens.spacing.s16),
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text:
                                          'Declaro que li e estou de acordo com os ',
                                      style: Tokens
                                          .typography
                                          .paragraph02Regular
                                          .copyWith(
                                            color:
                                                Tokens.colors.neutralDark.s500,
                                          ),
                                    ),
                                    TextSpan(
                                      text: 'termos de abertura',
                                      style: Tokens
                                          .typography
                                          .paragraph02Regular
                                          .copyWith(
                                            color:
                                                Tokens.colors.neutralDark.s500,
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          LoggerService.info(
                                            'Usuário tocou para visualizar termos de abertura',
                                            metadata: LoggerMetadata(
                                              resource: 'OnboardingScreenV2',
                                              userId: viewModel.user?.userId,
                                              additionalData: {
                                                'action': 'view_terms',
                                              },
                                              response: {
                                                'terms_id': viewModel
                                                    .onboardingModel
                                                    .bankingTerm
                                                    ?.id,
                                              },
                                            ),
                                          );

                                          final bankingTerm = viewModel
                                              .onboardingModel
                                              .bankingTerm;

                                          if (bankingTerm == null) {
                                            LoggerService.warn(
                                              'Nenhum termo de abertura disponível',
                                              metadata: const LoggerMetadata(
                                                resource: 'OnboardingScreenV2',
                                                additionalData: {
                                                  'action': 'view_terms',
                                                },
                                              ),
                                            );
                                            return;
                                          }

                                          showTermsModal(
                                            context,
                                            'Termos de abertura da conta de pagamento PJ da Caveo',
                                            bankingTerm.rawText,
                                          );
                                        },
                                    ),
                                    TextSpan(
                                      text:
                                          ' da conta de pagamento PJ da Caveo.',
                                      style: Tokens
                                          .typography
                                          .paragraph02Regular
                                          .copyWith(
                                            color:
                                                Tokens.colors.neutralDark.s500,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ).visibility(
                      viewModel.onboardingModel.bankingTerm != null &&
                          !viewModel.loadCommand.value.isRunning,
                    ),
                    SizedBox(height: Tokens.spacing.s20),
                    ButtonWidget(
                      text: 'Enviar documentação',
                      onPressed: () {
                        LoggerService.info(
                          'Usuário tocou em enviar documentação',
                          metadata: LoggerMetadata(
                            resource: 'OnboardingScreenV2',
                            userId: viewModel.user?.userId,
                            additionalData: {'action': 'send_documents_button'},
                            response: {
                              'current_step': viewModel
                                  .onboardingModel
                                  .currentStep
                                  .toString(),
                              'current_answer': viewModel
                                  .onboardingModel
                                  .currentAnswer
                                  .toString(),
                              'terms_checked': _isTermsChecked,
                              'has_banking_term':
                                  viewModel.onboardingModel.bankingTerm != null,
                            },
                          ),
                        );

                        viewModel.sendDocumentsCommand.execute();
                      },
                      isDisabled:
                          viewModel.sendDocumentsCommand.value.isRunning ||
                          viewModel.loadCommand.value.isRunning ||
                          (viewModel.onboardingModel.bankingTerm != null &&
                              !_isTermsChecked),
                      isLoading:
                          viewModel.sendDocumentsCommand.value.isRunning ||
                          viewModel.loadCommand.value.isRunning,
                    ).visibility(!viewModel.loadCommand.value.isRunning),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
