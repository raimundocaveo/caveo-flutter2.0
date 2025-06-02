import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:result_command/result_command.dart';
import '../../../../../design-system/tokens.dart';
import '../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../support/placeholders/loading_placeholder.dart';
import '../../../../../support/styles/app_fonts.dart';
import '../../../../../support/utils/constants.dart';
import '../../../../../support/utils/event_trigger.dart';
import '../../../../../support/utils/svg_viewer.dart';
import '../../../../design-system/ui/button.dart';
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
    EventTrigger.triggerEvent(event: Event.visualizou_etapas_processo_inicio);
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
      appBar: const OnboardingHeaderWidget(
        leading: Padding(
          padding: EdgeInsets.only(left: 16, top: 8, bottom: 8),
          child: OnboardingProfileButton(),
        ),
        title: SvgViewer(
          assetPath: Constants.icCaveoLogoPath,
          color: Color(0xFF65E07C),
          height: 35,
          width: 35,
        ),
        actions: [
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
                      Text(
                        'Olá, ${viewModel.user?.name ?? '-'}',
                        style: AppFonts.golosTextRegular(
                          18,
                          Tokens.colors.neutral.s500,
                        ),
                      ),
                      SizedBox(height: Tokens.spacing.s4),
                      Text(
                        'Vamos começar a abrir a sua\n'
                        'empresa? Tudo acontece por aqui! É\n'
                        'só seguir os passos abaixo.',
                        style: AppFonts.golosTextBold(
                          18,
                          Tokens.colors.neutral.s900,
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
            builder: (_, __) {
              return SafeArea(
                minimum: const EdgeInsets.only(
                  bottom: 14,
                ),
                child: ButtonWidget(
                  text: 'Enviar documentação',
                  onPressed: viewModel.sendDocumentsCommand.execute,
                  isDisabled: viewModel.sendDocumentsCommand.isRunning ||
                      viewModel.loadCommand.isRunning,
                  isLoading: viewModel.sendDocumentsCommand.isRunning ||
                      viewModel.loadCommand.isRunning,
                ).visibility(!viewModel.loadCommand.isRunning),
              );
            },
          ),
        ),
      ),
    );
  }
}
