import 'dart:ui';

import 'package:flutter/material.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../utils/localize.dart';

class LoadingDialog extends StatelessWidget {
  const LoadingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
      child: AlertDialog(
        elevation: 0,
        actionsPadding: EdgeInsets.zero,
        backgroundColor: ApplicationColors.transparent,
        alignment: Alignment.center,
        content: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              color: ApplicationColors.white,
            ),
            const SizedBox(height: 20),
            Text(
              l10n.awaitLabel,
              style: ApplicationTypography.segoeRegular(
                16,
                ApplicationColors.white,
              ),
            )
          ],
        ),
      ),
    );
  }
}
