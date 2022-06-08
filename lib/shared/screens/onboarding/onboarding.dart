import 'package:caveo/shared/components/gradient_button.dart';
import 'package:caveo/shared/components/skip_button.dart';
import 'package:caveo/shared/components/page_indicator.dart';
import 'package:caveo/shared/screens/auth/login.dart';
import 'package:caveo/shared/services/storage_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../utils/app_text_styles.dart';

class Onboarding extends StatefulWidget {
  @override
  OnboardingState createState() => OnboardingState();
}

class OnboardingState extends State<Onboarding> {
  PageController _pageController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: 0,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  onChangedFunction(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  void goToMainView(BuildContext context) async {
    final storage = Provider.of<StorageService>(context, listen: false);
    await storage.setValue(key: "onboard_showed", value: true);
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => Login()));
  }

  void nextPage(BuildContext context) {
    if (currentIndex == 2) {
      goToMainView(context);
    } else {
      _pageController.nextPage(
          duration: Duration(milliseconds: 400), curve: Curves.easeInOutQuad);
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
                  buildOnboardingPage(
                      context,
                      "assets/onboarding_01.png",
                      "Controle seus serviços",
                      "Tome nota de todos os seus serviços e clientes. Chega de planilhas extensas!"),
                  buildOnboardingPage(
                      context,
                      "assets/onboarding_02.png",
                      "Acompanhe seu faturamento",
                      "Veja os detalhes dos seus pagamentos e faturas mensais."),
                  buildOnboardingPage(
                      context,
                      "assets/onboarding_03.png",
                      "Bem-vindo ao Caveo",
                      "Agora você pode ter toda a sua contabilidade na palma da mão."),
                ],
              ),
            ),
            buildIndicatorRow(),
            GradientButton(
              sizeButtonHeight: 70,
              child: const Text("Continuar",
                  style: TextStyles.labelButtonText),
              startColor: Theme.of(context).primaryColor,
              endColor: Theme.of(context).colorScheme.secondary,
              onPressed: () {
                nextPage(context);
              },
            )
          ],
        ),
      ),
    );
  }

  Widget buildOnboardingPage(BuildContext context, String imagePath, String title, String body) {
    return Column(
      children: <Widget>[
        AspectRatio(
          aspectRatio: 0.82,
          child: Image(image: AssetImage(imagePath)),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(title, style: TextStyles.titleLogin.copyWith(fontSize: 20)),
              const SizedBox(height: 16),
              Text(body,
                  textAlign: TextAlign.center,
                  style: TextStyles.labelReviews)
            ],
          ),
        ),
      ],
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
