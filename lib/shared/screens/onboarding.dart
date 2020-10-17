import 'package:caveo/shared/components/gradient_button.dart';
import 'package:caveo/shared/components/page_indicator.dart';
import 'package:caveo/shared/screens/login.dart';
import 'package:caveo/shared/screens/main_view.dart';
import 'package:flutter/material.dart';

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

  void nextPage() {
    print(currentIndex);
    if (currentIndex == 2) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
    } else {
      _pageController.nextPage(
          duration: Duration(milliseconds: 400), curve: Curves.easeInOutQuad);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Flexible(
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
          SizedBox(height: 16.0),
          GradientButton(
            child: Text("Continuar",
                style: Theme.of(context)
                    .textTheme
                    .bodyText2
                    .copyWith(color: Colors.white)),
            startColor: Theme.of(context).primaryColor,
            endColor: Theme.of(context).accentColor,
            onPressed: () {
              nextPage();
            },
          )
        ],
      ),
    );
  }

  Widget buildOnboardingPage(
      BuildContext context, String imagePath, String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(top: 32.0),
      child: Column(
        children: <Widget>[
          Image(image: AssetImage(imagePath)),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 36.0, vertical: 24.0),
            child: Column(
              children: [
                Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .headline5
                      .copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16.0),
                Text(body,
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .headline3
                        .copyWith(fontSize: 18.0, fontWeight: FontWeight.w300))
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildIndicatorRow() {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        PageIndicator(
          positionIndex: 0,
          currentIndex: currentIndex,
        ),
        SizedBox(
          width: 8.0,
        ),
        PageIndicator(
          positionIndex: 1,
          currentIndex: currentIndex,
        ),
        SizedBox(
          width: 8.0,
        ),
        PageIndicator(
          positionIndex: 2,
          currentIndex: currentIndex,
        ),
      ],
    );
  }
}
