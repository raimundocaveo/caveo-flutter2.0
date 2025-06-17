import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../design-system/tokens.dart';
import '../styles/app_fonts.dart';
import '../utils/constants.dart';

class EmptyPlaceholder extends StatelessWidget {
  final String message;
  final bool isSubscription;
  final Color textColor;

  EmptyPlaceholder(
      {
    super.key,
    required this.message,
    this.isSubscription = false,
      Color? textColor})
      : textColor = textColor ?? Tokens.colors.neutralLight.s600;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          isSubscription ? SvgPicture.asset(Constants.subscriptionPath) : Image.asset(Constants.imgEmptyListPath),
          const SizedBox(height: 24),
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppFonts.golosTextRegular(16, textColor),
          ),
        ],
      ),
    );
  }
}
