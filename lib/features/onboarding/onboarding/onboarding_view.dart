import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../shared/components/skip_button.dart';
import '../../../support/components/custom_painter/rounded_bottom_path.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../components/indicator_page_view.dart';
import '../components/onboarding_content.dart';

abstract class OnboardingViewModelProtocol with ChangeNotifier {
  int get currentPage;
  PageController get pageController;
  double get valueProgressIndicator;

  void onChangedPageView(int index);
  void didTapSkipOnboarding();
  void didTapNextPage();
}

class OnboardingView extends StatelessWidget {
  final OnboardingViewModelProtocol viewModel;

  const OnboardingView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      backgroundColor: Tokens.colors.neutralDark.s50,
      body: Stack(
        children: [
          ClipPath(
            clipper: RoundedBottomPath(),
            child: Container(
              height: 500,
              color: Tokens.colors.neutralDark.s50,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 32),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: SkipButton(onPressed: viewModel.didTapSkipOnboarding),
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: viewModel.pageController,
                    onPageChanged: viewModel.onChangedPageView,
                    children: [
                      OnboardingContent(
                        imagePath: Constants.imgHandPhonePath,
                        title: l10n.onboardingFirstTitleLabel,
                        description: l10n.onboardingFirstDescriptionLabel,
                      ),
                      OnboardingContent(
                        imagePath: Constants.imgReportDataPath,
                        title: l10n.onboardingSecondTitleLabel,
                        description: l10n.onboardingSecondDescriptionLabel,
                      ),
                      OnboardingContent(
                        imagePath: Constants.imgHandReportPath,
                        title: l10n.onboardingThirdTitleLabel,
                        description: l10n.onboardingThirdDescriptionLabel,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: AnimatedBuilder(
                    animation: viewModel,
                    builder: (_, __) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IndicatorPageView(currentPage: viewModel.currentPage),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox.square(
                                dimension: 70,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  value: viewModel.valueProgressIndicator,
                                  color: ApplicationColors.greenMainButton01,
                                  backgroundColor: ApplicationColors.grey.withAlpha(50),
                                ),
                              ),
                              ElevatedButton(
                                onPressed: viewModel.didTapNextPage,
                                style: ElevatedButton.styleFrom(
                                  shape: const CircleBorder(),
                                  padding: const EdgeInsets.all(16),
                                  backgroundColor: ApplicationColors.greenMainButton01,
                                  foregroundColor: ApplicationColors.greenMainButton02,
                                ),
                                child: const Icon(Icons.arrow_forward_ios, color: ApplicationColors.white),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
