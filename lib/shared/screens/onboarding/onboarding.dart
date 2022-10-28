import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/application_typography.dart';
import '../../components/gradient_button.dart';
import '../../components/page_indicator.dart';
import '../../components/skip_button.dart';
import '../../services/storage_service.dart';
import '../auth/login.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  OnboardingState createState() => OnboardingState();
}

class OnboardingState extends State<Onboarding> {
  late PageController _pageController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void onChangedFunction(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  Future<void> goToMainView(BuildContext context) async {
    final storage = Provider.of<StorageService>(context, listen: false);
    await storage.setValue(key: 'is_first_access', value: false);
    await Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const Login()));
  }

  void nextPage(BuildContext context) {
    if (currentIndex == 2) {
      goToMainView(context);
    } else {
      _pageController.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOutQuad);
    }
  }

  Widget _buildSkipButton(BuildContext context) {
    return Row(
      children: [
        const Spacer(),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: SkipButton(
            onPressed: () {
              goToMainView(context);
            },
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 32.0),
        child: Column(
          children: [
            _buildSkipButton(context),
            Expanded(
              child: PageView(
                onPageChanged: onChangedFunction,
                controller: _pageController,
                children: <Widget>[
                  buildOnboardingPage(context, 'assets/onboarding_01.png', 'Controle seus serviços',
                      'Tome nota de todos os seus serviços e clientes. Chega de planilhas extensas!'),
                  buildOnboardingPage(context, 'assets/onboarding_02.png', 'Acompanhe seu faturamento',
                      'Veja os detalhes dos seus pagamentos e faturas mensais.'),
                  buildOnboardingPage(context, 'assets/onboarding_03.png', 'Bem-vindo ao Caveo',
                      'Agora você pode ter toda a sua contabilidade na palma da mão.'),
                ],
              ),
            ),
            buildIndicatorRow(),
            GradientButton(
              sizeButtonHeight: 70,
              startColor: Theme.of(context).primaryColor,
              endColor: Theme.of(context).colorScheme.secondary,
              onPressed: () {
                nextPage(context);
              },
              child: const Text('Continuar', style: ApplicationTypography.labelButtonText),
            )
          ],
        ),
      ),
    );
  }

  Widget buildOnboardingPage(BuildContext context, String imagePath, String title, String body) {
    return DefaultScrollView(
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1.1,
            child: Image(image: AssetImage(imagePath)),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  title,
                  style: ApplicationTypography.titleLogin.copyWith(fontSize: 20),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(body, textAlign: TextAlign.center, style: ApplicationTypography.labelReviews)
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildIndicatorRow() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          PageIndicator(
            positionIndex: 0,
            currentIndex: currentIndex,
          ),
          const SizedBox(
            width: 8.0,
          ),
          PageIndicator(
            positionIndex: 1,
            currentIndex: currentIndex,
          ),
          const SizedBox(
            width: 8.0,
          ),
          PageIndicator(
            positionIndex: 2,
            currentIndex: currentIndex,
          ),
        ],
      ),
    );
  }
}
