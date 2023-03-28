import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../shared/components/gradient_button.dart';
import '../../../shared/utils/gradients.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';

abstract class ForceUpdateViewModelProtocol with ChangeNotifier {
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
        decoration: CaveoGradients.gradientBlue,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                SvgPicture.asset(Constants.icCaveoPath),
                const SizedBox(height: 40),
                const Spacer(flex: 2),
                Text(
                  'Existe uma atualização pendente.',
                  style: ApplicationTypography.poppinsSemiBold(24, ApplicationColors.white),
                ),
                const SizedBox(height: 16),
                Text(
                  'Para continuar utilizando o aplicativo é necessário atualizá-lo.',
                  style: ApplicationTypography.poppinsMedium(16, ApplicationColors.lightBlue),
                ),
                const SizedBox(height: 16),
                const Spacer(flex: 4),
                GradientButton(
                  onPressed: viewModel.didTapUpdate,
                  endColor: ApplicationColors.white,
                  borderRadius: BorderRadius.circular(32.0),
                  startColor: ApplicationColors.white,
                  child: Text(
                    'Atualizar',
                    style: ApplicationTypography.poppinsSemiBold(
                      18,
                      ApplicationColors.baseBlue01,
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
