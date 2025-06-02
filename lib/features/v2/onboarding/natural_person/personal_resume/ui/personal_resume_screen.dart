import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../design-system/tokens.dart';
import '../../../../../../design-system/ui/button.dart';
import '../../../../../../design-system/ui/checkbox/checkbox.dart';
import '../../../../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../../../../support/placeholders/loading_placeholder.dart';
import '../../../../../../support/utils/constants.dart';
import '../../../../../../support/utils/event_trigger.dart';
import '../../../data/models/onboarding_enums.dart';
import '../../../ui/onboarding_header_widget.dart';
import '../view_models/personal_resume.viewmodel.dart';
import 'personal_complementary_data.dart';
import 'personal_personal_documents_widget.dart';
import 'personal_professional_situation.dart';
import 'personal_resume_title_widget.dart';

class PersonResumeScreen extends StatefulWidget {
  const PersonResumeScreen({super.key});

  @override
  State<PersonResumeScreen> createState() => _PersonResumeScreenState();
}

class _PersonResumeScreenState extends State<PersonResumeScreen> {
  late PersonalResumeViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = Provider.of<PersonalResumeViewModel>(context, listen: false);
    viewModel.resumeCommand.addListener(_listenable);
    viewModel.saveResumeCommand.addListener(_listenableSaveResume);
    viewModel.resumeCommand.execute();
    EventTrigger.triggerEvent(event: Event.visualizou_revisao_dados_pessoais);
  }

  void _listenable() {
    if (viewModel.resumeCommand.isFailure) {
      showDefaultBottomSheet(
        title: 'Erro ao carregar os dados',
        iconPath: Constants.icRedClosePath,
        message: 'Tente novamente mais tarde',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
      );
    }
  }

  void _listenableSaveResume() {
    if (viewModel.saveResumeCommand.isFailure) {
      showDefaultBottomSheet(
        title: 'Erro ao salvar os dados',
        iconPath: Constants.icRedClosePath,
        message: 'Tente novamente mais tarde',
        cancelButtonLabel: 'Fechar',
        onTapCancelButton: Navigator.of(context).pop,
      );
    }

    if (viewModel.saveResumeCommand.isSuccess) {
      final currentStep =
          viewModel.onboardingViewModel.onboardingModel.currentStep;

      if (currentStep == OpeningStep.onboardingFinished) {
        Navigator.pushNamed(context, '/home');
        return;
      }

      Navigator.pushNamed(context, '/onboarding/legal_person/legal_resume');
    }
  }

  @override
  void dispose() {
    super.dispose();
    viewModel.resumeCommand.removeListener(_listenable);
    viewModel.saveResumeCommand.removeListener(_listenableSaveResume);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalResumeViewModel>();

    return Scaffold(
      backgroundColor: Tokens.colors.neutral.s50,
      appBar: OnboardingHeaderWidget(
        backgroundColor: Tokens.colors.neutral.s50,
      ),
      extendBodyBehindAppBar: true,
      extendBody: true,
      body: SafeArea(
        minimum: EdgeInsets.only(
          bottom: Tokens.spacing.s24,
        ),
        child: RefreshIndicator(
          onRefresh: () => viewModel.resumeCommand.execute(),
          child: AnimatedBuilder(
            animation: viewModel.resumeCommand,
            builder: (context, child) {
              if (viewModel.resumeCommand.isRunning) {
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
                        child: Column(
                          children: [
                            const PersonResumeTitle(),
                            SizedBox(
                              height: Tokens.spacing.s24,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Column(children: [
                            const PersonalDocuments(),
                            const PersonalComplementaryData(),
                            const PersonalProfessionalSituation(),
                            SizedBox(
                              height: Tokens.spacing.s24,
                            ),
                            ValueListenableBuilder(
                              valueListenable: viewModel.hasRead,
                              builder: (context, value, child) {
                                return CheckboxWidget(
                                  isChecked: viewModel.hasRead.value,
                                  onChanged: (value) {
                                    viewModel.hasRead.value = value ?? false;
                                  },
                                  text:
                                      'Declaro que li e confirmo que os dados pessoais informados acima estão corretos.',
                                );
                              },
                            )
                          ]),
                        ),
                      )
                    ],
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
              viewModel.resumeCommand,
              viewModel.hasRead,
              viewModel.personalResumeModelNotifier,
              viewModel.saveResumeCommand
            ]),
            builder: (context, child) {
              return ButtonWidget(
                text: 'Continuar',
                isDisabled: _handleValidateForm(viewModel),
                isLoading: viewModel.resumeCommand.isRunning ||
                    viewModel.saveResumeCommand.isRunning,
                variant: ButtonVariant.success,
                onPressed: () => {
                  EventTrigger.triggerEvent(event: Event.clicou_confirmar_dados_pessoais),
                  viewModel.saveResumeCommand.execute(),
                },
              );
            },
          ),
        ),
      ),
    );
  }

  bool _handleValidateForm(PersonalResumeViewModel viewModel) {
    final isLoading = viewModel.resumeCommand.isRunning;
    final isValid = viewModel.validator
        .validate(viewModel.personalResumeModelNotifier.value)
        .isValid;
    final hasRead = viewModel.hasRead.value;

    return isLoading || !isValid || !hasRead;
  }
}
