import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';

class LoadingPlaceholder extends StatelessWidget {
  final bool isWithScaffold;

  const LoadingPlaceholder({super.key, this.isWithScaffold = false});

  @override
  Widget build(BuildContext context) {
    if (isWithScaffold) {
      return Scaffold(
        backgroundColor: ApplicationColors.white,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              child: Center(
                child: CircularProgressIndicator(
                  color: ApplicationColors.baseBlue01,
                ),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              height: 90,
              child: DefaultTextStyle(
                style: ApplicationTypography.poppinsSemiBold(22, ApplicationColors.baseBlue01),
                child: AnimatedTextKit(
                  repeatForever: true,
                  animatedTexts: [
                    FadeAnimatedText('Quase lá...'),
                    FadeAnimatedText('Aguarde...'),
                    FadeAnimatedText('Estamos verificando...'),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}
