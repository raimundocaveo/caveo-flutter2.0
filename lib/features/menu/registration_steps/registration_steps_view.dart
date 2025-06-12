import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

import '../../../design-system/tokens.dart';
import '../../../support/components/shadow_separator.dart';
import '../../../support/placeholders/empty_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../menu/menu_view.dart';
import 'components/registration_congratulations.dart';
import 'components/registration_drawer.dart';
import 'components/registration_page_view.dart';
import 'components/widgets/registration_step_circle_button.dart';
import 'models/step_registration.dart';

abstract class RegistrationStepsViewModelProtocol extends ChangeNotifier {
  bool get isEmpty;
  bool get isLoading;
  bool get hasFinished;
  bool get hasNotViewedInformative;
  String get stepFourCustomButtonLabel;

  List<StepRegistration> get steps;

  PageController? get pageScrollController;
  AnimationController get lottieController;
  AutoScrollController get indicatorScrollController;

  void showConfettiAnimation();
  void verifyScheduling();
  void didTapMyWallet();
  void didTapConclude();
  void didTapStepFourCustomButton();
}

class RegistrationStepsView extends StatelessWidget {
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  RegistrationStepsView({super.key, required this.viewModel});

  final RegistrationStepsViewModelProtocol viewModel;

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, __) {
        if (viewModel.isLoading) {
          return Scaffold(
            backgroundColor: Tokens.colors.darkBackground.s500,
            body: Center(
              child: LoadingAnimationWidget.inkDrop(
                  size: 40, color: AppColors.white),
            ),
          );
        }

        if (viewModel.isEmpty) {
          return Scaffold(
            backgroundColor: AppColors.blue01,
            body: EmptyPlaceholder(
              textColor: AppColors.white,
              message: l10n.registrationStepsYouDoNotYetHaveRegistration,
            ),
          );
        }

        return Scaffold(
          key: _key,
          backgroundColor: Tokens.colors.darkBackground.s500,
          drawer: RegistrationDrawer(
            steps: viewModel.steps,
            onTapStep: (index) =>
                viewModel.pageScrollController?.jumpToPage(index),
          ),
          body: Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                  center: Alignment.bottomCenter,
                  radius: 1.0,
                  colors: [
                    Tokens.colors.digitalBlue.s500.withOpacity(0.15),
                    const Color(0x00004A59),
                  ],
                  stops: const [0.1, 0.60],
                  transform: const HorizontalStretchTransform(1.5)),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: () => _key.currentState?.openDrawer(),
                            icon:
                                const Icon(Icons.menu, color: AppColors.white),
                          ),
                          Expanded(
                            child: Stack(
                              alignment: Alignment.centerLeft,
                              children: [
                                SizedBox(
                                  height: 40,
                                  child: ListView.separated(
                                    controller:
                                        viewModel.indicatorScrollController,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    scrollDirection: Axis.horizontal,
                                    itemCount: viewModel.steps.length,
                                    itemBuilder: (_, index) {
                                      final step = viewModel.steps[index];

                                      return AutoScrollTag(
                                        index: index,
                                        key: ValueKey('indicator_index_$index'),
                                        controller:
                                            viewModel.indicatorScrollController,
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                            left: index == 0 ? 16 : 0,
                                            right: index ==
                                                    (viewModel.steps.length - 1)
                                                ? 16
                                                : 0,
                                          ),
                                          child: RegistrationStepCircleButton(
                                            step: step,
                                            didTap: () {
                                              viewModel.pageScrollController
                                                  ?.animateToPage(
                                                index,
                                                duration: const Duration(
                                                    milliseconds: 250),
                                                curve: Curves.ease,
                                              );
                                            },
                                          ),
                                        ),
                                      );
                                    },
                                    separatorBuilder: (_, __) {
                                      return const SizedBox(
                                        width: 56,
                                        child: Divider(
                                            thickness: 2,
                                            color: AppColors.white15),
                                      );
                                    },
                                  ),
                                ),
                                // const ShadowSeparator(
                                //   width: 16,
                                //   height: 40,
                                //   color: AppColors.blue01,
                                //   vertical: true,
                                // ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: Stack(
                          children: [
                            PageView.builder(
                              itemCount: viewModel.steps.length,
                              physics: const BouncingScrollPhysics(),
                              controller: viewModel.pageScrollController,
                              onPageChanged: (index) {
                                viewModel.indicatorScrollController
                                    .scrollToIndex(
                                  index,
                                  preferPosition: AutoScrollPosition.middle,
                                );
                              },
                              itemBuilder: (context, index) {
                                final step = viewModel.steps[index];

                                if (index == viewModel.steps.lastStepIndex &&
                                    viewModel.hasFinished) {
                                  return RegistrationCongratulations(
                                    step: step,
                                    didTapConclude: viewModel.didTapConclude,
                                    showAnimation:
                                        viewModel.showConfettiAnimation,
                                    isConcludeButtonVisible:
                                        viewModel.hasNotViewedInformative,
                                  );
                                }

                                return RegistrationPageView(
                                  step: step,
                                  onTapEmitCertificate:
                                      viewModel.verifyScheduling,
                                  onTapMyWallet: viewModel.didTapMyWallet,
                                  stepFourCustomButtonLabel:
                                      viewModel.stepFourCustomButtonLabel,
                                  onTapStepFourCustomButton:
                                      viewModel.didTapStepFourCustomButton,
                                );
                              },
                            ),
                            // const ShadowSeparator(color: AppColors.blue01),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                IgnorePointer(
                  child: Lottie.asset(
                    Constants.congratulationsOpenCompanyAnimation,
                    controller: viewModel.lottieController,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
