import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';
import '../../home_factory.dart';

class HomeLoadingErrorScreen extends StatelessWidget {
  const HomeLoadingErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Tokens.colors.darkBackground.s500,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pushNamedAndRemoveUntil(
            context,
            HomeFactory.route,
            (route) => false,
          ),
        ),
      ),
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Transform.scale(
                scaleX: 2.0,
                child: ClipRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 100),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: const Alignment(0, -0.08),
                          radius: 1.3,
                          colors: [
                            Tokens.colors.darkBackground.s500,
                            Tokens.colors.darkBackground.s500,
                            Tokens.colors.digitalBlue.s500,
                          ],
                          stops: const [0.0, 0.66, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  Text(
                    'Ops! Algo deu errado',
                    style: Tokens.typography.display01Bold.copyWith(
                      color: Tokens.colors.neutral.s50,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Não conseguimos carregar suas informações. '
                    'Verifique sua conexão com a internet e tente novamente!',
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.neutralDark.s100,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  SafeArea(
                    minimum: EdgeInsets.only(bottom: Tokens.spacing.s16),
                    child: ButtonWidget(
                      variant: ButtonVariant.secondary,
                      text: 'Recarregar',
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                            context, HomeFactory.route);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
