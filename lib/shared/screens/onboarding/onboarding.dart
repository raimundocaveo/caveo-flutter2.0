import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/constants.dart';
import '../../components/page_indicator.dart';
import '../../components/skip_button.dart';
import '../../services/storage_service.dart';
import '../auth/login.dart';

class CustomOnboardingClipPath extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;

    final path = Path();

    //  path.moveTo(0, size.height * 0.5);
    path.lineTo(0, h);

    path.quadraticBezierTo(size.width * 0.5, size.height - 50, size.width, size.height);
    path.lineTo(size.width, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}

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
      backgroundColor: Colors.grey.shade100,
      body: Stack(
        children: [
          ClipPath(
            clipper: CustomOnboardingClipPath(),
            child: Container(
              color: Colors.white,
              height: 500,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 32.0),
            child: Column(
              children: [
                _buildSkipButton(context),
                Expanded(
                  child: PageView(
                    onPageChanged: onChangedFunction,
                    controller: _pageController,
                    children: <Widget>[
                      buildOnboardingPage(context, Constants.imgHandPhonePath, 'Controle seus serviços',
                          'Tome nota de todos os seus serviços e clientes. Chega de planilhas externas.'),
                      buildOnboardingPage(context, Constants.imgReportDataPath, 'Acompanhe seu faturamento',
                          'Veja os detalhes dos seus pagamentos e faturas mensais.'),
                      buildOnboardingPage(context, Constants.imgHandReportPath, 'Bem-vindo ao Caveo',
                          'Agora você pode ter toda sua contabilidade na palma da sua mão.'),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildIndicatorRow(),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            height: 80,
                            width: 80,
                            child: CircularProgressIndicator(
                              value: 0.35 + currentIndex * 0.33,
                              backgroundColor: Colors.grey.shade300,
                              color: ApplicationColors.greenMainButton01,
                              strokeWidth: 2,
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              nextPage(context);
                            },
                            style: ElevatedButton.styleFrom(
                              shape: const CircleBorder(),
                              padding: const EdgeInsets.all(20),
                              backgroundColor: ApplicationColors.greenMainButton01,
                              foregroundColor: ApplicationColors.greenMainButton02,
                            ),
                            child: const Icon(Icons.arrow_forward_ios, color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
                // GradientButton(
                //   sizeButtonHeight: 70,
                //   startColor: Theme.of(context).primaryColor,
                //   endColor: Theme.of(context).colorScheme.secondary,
                //   onPressed: () {
                //     nextPage(context);
                //   },
                //   child: const Text('Continuar', style: ApplicationTypography.labelButtonText),
                // )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildOnboardingPage(BuildContext context, String imagePath, String title, String body) {
    return DefaultScrollView(
      child: Column(
        children: [
          SvgPicture.asset(imagePath),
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
