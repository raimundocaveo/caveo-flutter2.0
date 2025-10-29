import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../design-system/ui/button.dart';
import '../../../design-system/ui/gradient_background/gradient_background.dart';
import '../../../support/utils/localize.dart';

abstract class ForceUpdateViewModelProtocol {
  void didTapUpdate();
}

class ForceUpdateView extends StatelessWidget {
  final ForceUpdateViewModelProtocol viewModel;

  const ForceUpdateView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      body: Container(
        color: Tokens.colors.darkBackground.s500,
        child: GradientBackground(
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: Tokens.spacing.s64),
                  Text(
                    l10n.forceUpdateHasUpdatePendingLabel,
                    style: Tokens.typography.display01SemiBold
                        .copyWith(color: Tokens.colors.neutralLight.s500),
                  ),
                  SizedBox(height: Tokens.spacing.s16),
                  Text(
                    l10n.forceUpdateContinueUsingTheAppLabel,
                    style: Tokens.typography.paragraph01Regular
                        .copyWith(color: Tokens.colors.darkBackground.s100),
                  ),
                  SizedBox(height: Tokens.spacing.s16),
                  const Spacer(flex: 16),
                  ButtonWidget(
                    onPressed: viewModel.didTapUpdate,
                    text: l10n.forceUpdateToUpdateLabel,
                    variant: ButtonVariant.secondary,
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
