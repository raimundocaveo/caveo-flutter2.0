import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../design-system/tokens.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';

class OnboardingContent extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;

  const OnboardingContent({
    super.key,
    required this.title,
    required this.imagePath,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultScrollView(
      child: Column(
        children: [
          Expanded(
            flex: 4,
            child: SvgPicture.asset(imagePath),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  title,
                  style: Tokens.typography.heading01Medium
                      .copyWith(color: Tokens.colors.neutralLight.s500),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: Tokens.typography.paragraph01Medium
                      .copyWith(color: Tokens.colors.neutralLight.s600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
