import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';
import '../utils/localize.dart';

class TextAnimationPlaceholder extends StatelessWidget {
  const TextAnimationPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Column(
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
            style: AppFonts.golosTextSemiBold(22, AppColors.baseBlue01),
            child: AnimatedTextKit(
              repeatForever: true,
              animatedTexts: [
                FadeAnimatedText(l10n.textAnimationLoading1Title),
                FadeAnimatedText(l10n.textAnimationLoading2Title),
                FadeAnimatedText(l10n.textAnimationLoading3Title),
                FadeAnimatedText(l10n.textAnimationLoading4Title),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
