import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';
import '../utils/localize.dart';

class ChartErrorPlaceholder extends StatelessWidget {
  const ChartErrorPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          FontAwesomeIcons.chartSimple,
          size: 90,
          color: ApplicationColors.lightGrey80,
        ),
        const SizedBox(
          height: 12,
        ),
        Text(
          l10n.alertTryAgainLaterTitle,
          style: AppFonts.golosTextRegular(18, AppColors.darkGrey),
        ),
      ],
    );
  }
}
