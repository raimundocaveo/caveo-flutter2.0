import 'package:flutter/material.dart';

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

// POC Production
class OnboardingView extends StatelessWidget {
  final OnboardingViewModelProtocol viewModel;

  const OnboardingView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Stack(
        children: [
          ClipPath(
            clipper: RoundedBottomPath(),
            child: Container(
              color: ApplicationColors.white,
              height: 500,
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
                    children: const [
                      OnboardingContent(
                        imagePath: Constants.imgHandPhonePath,
                        title: 'Controle seus serviços',
                        description: 'Tome nota de todos os seus serviços e clientes. Chega de planilhas externas.',
                      ),
                      OnboardingContent(
                        imagePath: Constants.imgHandPhonePath,
                        title: 'Acompanhe seu faturamento',
                        description: 'Veja os detalhes dos seus pagamentos e faturas mensais.',
                      ),
                      OnboardingContent(
                        imagePath: Constants.imgHandPhonePath,
                        title: 'Bem-vindo ao Caveo',
                        description: 'Agora você pode ter toda sua contabilidade na palma da sua mão.',
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(26),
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
                                  value: viewModel.valueProgressIndicator,
                                  backgroundColor: Colors.grey.shade300,
                                  color: ApplicationColors.greenMainButton01,
                                  strokeWidth: 2,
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
                                child: const Icon(Icons.arrow_forward_ios, color: Colors.white),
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
