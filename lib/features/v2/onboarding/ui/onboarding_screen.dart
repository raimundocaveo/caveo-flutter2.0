import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../support/placeholders/loading_placeholder.dart';
import '../../../../../support/utils/constants.dart';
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
    viewModel = Provider.of<OnboardingViewModel>(context, listen: false);
    viewModel.loadCommand.addListener(_listenable);
    viewModel.sendDocumentsCommand.addListener(_listenableSendDocuments);
    viewModel.getUserDataCommand.addListener(_listenableGetUserData);
    viewModel.getUserDataCommand.execute();
    viewModel.loadCommand.execute();
  }

  Future<void> _listenableGetUserData() async {
    if (viewModel.getUserDataCommand.isFailure) {
      showDefaultBottomSheet(
        title: 'Erro ao carregar as informações',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: () async => await viewModel.logout(),
        height: 350,
      );
    }
  }

  bool _isTermsChecked = false;

  void _onTermsChecked(bool value) {
    setState(() {
      _isTermsChecked = value;
    });
  }

  void _listenableSendDocuments() {
    if (viewModel.sendDocumentsCommand.isSuccess) {
      final result =
          viewModel.sendDocumentsCommand.value as SuccessCommand<String>;
      Navigator.of(context).pushNamed(result.value);
    }

    if (viewModel.sendDocumentsCommand.isFailure) {
      showDefaultBottomSheet(
        title: 'Erro ao enviar a documentação',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 350,
      );
    }
  }

  void _listenable() {
    final viewModel = context.read<OnboardingViewModel>();

    if (viewModel.loadCommand.isFailure) {
      showDefaultBottomSheet(
        title: 'Erro ao carregar as informações',
        iconPath: Constants.icRedClosePath,
        message: 'Por favor, tente novamente mais tarde.',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
        height: 350,
      );
    }
  }

  @override
  void dispose() {
    super.dispose();
    viewModel.loadCommand.removeListener(_listenable);
    viewModel.sendDocumentsCommand.removeListener(_listenableSendDocuments);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<OnboardingViewModel>();

    return Scaffold(
      appBar: OnboardingHeaderWidget(
        leading: const Padding(
          padding: EdgeInsets.only(left: 16, top: 8, bottom: 8),
          child: OnboardingProfileButton(),
        ),
        title: ShaderMask(
          shaderCallback: (Rect bounds) {
            return LinearGradient(
              colors: [
                Tokens.colors.brandGreen.s500,
                Tokens.colors.digitalBlue.s500,
              ],
            ).createShader(bounds);
          },
          blendMode: BlendMode.srcIn,
          child: const SvgViewer(
            assetPath: Constants.icCaveoLogoPath,
            color: Colors.white, // necessário para o shader funcionar
            height: 35,
            width: 35,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: OnboardingHelpButton(),
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: viewModel.loadCommand.execute,
        child: AnimatedBuilder(
          animation: viewModel.loadCommand,
          builder: (_, __) {
            if (viewModel.loadCommand.isRunning) {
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
                      Text('Olá, ${viewModel.user?.name ?? '-'}',
                          style: Tokens.typography.heading02Regular
                              .copyWith(color: Tokens.colors.neutralDark.s400)),
                      SizedBox(height: Tokens.spacing.s4),
                      Text(
                          'Vamos começar a abrir a sua\n'
                          'empresa? Tudo acontece por aqui! É\n'
                          'só seguir os passos abaixo.',
                          style: Tokens.typography.heading01Bold
                              .copyWith(color: Tokens.colors.neutralDark.s500)),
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
            builder: (_, __) {
              return SafeArea(
                minimum: const EdgeInsets.only(
                  bottom: 14,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: Tokens.spacing.s16,
                      ),
                      child: GestureDetector(
                        onTap: () {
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
                                          .typography.paragraph02Regular
                                          .copyWith(
                                        color: Tokens.colors.neutralDark.s500,
                                      ),
                                    ),
                                    TextSpan(
                                      text: 'termos de abertura',
                                      style: Tokens
                                          .typography.paragraph02Regular
                                          .copyWith(
                                        color: Tokens.colors.neutralDark.s500,
                                        decoration: TextDecoration.underline,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          final bankingTerm = viewModel
                                              .onboardingModel.bankingTerm;

                                          if (bankingTerm == null) {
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
                                          .typography.paragraph02Regular
                                          .copyWith(
                                        color: Tokens.colors.neutralDark.s500,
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
                            !viewModel.loadCommand.isRunning),
                    SizedBox(height: Tokens.spacing.s20),
                    ButtonWidget(
                      text: 'Enviar documentação',
                      onPressed: viewModel.sendDocumentsCommand.execute,
                      isDisabled: viewModel.sendDocumentsCommand.isRunning ||
                          viewModel.loadCommand.isRunning ||
                          !_isTermsChecked,
                      isLoading: viewModel.sendDocumentsCommand.isRunning ||
                          viewModel.loadCommand.isRunning,
                    ).visibility(!viewModel.loadCommand.isRunning),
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
