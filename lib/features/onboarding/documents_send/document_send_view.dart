import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../shared/components/gradient_button.dart';
import '../../../shared/utils/gradients.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';

abstract class DocumentSendViewModelProtocol with ChangeNotifier {
  bool get showButton;
  String get username;
  bool get isLoadingNewForm;
  bool get isLoadingCurrentForm;

  void didTapNewForm();
  void didTapCurrentForm();
}

class DocumentSendView extends StatelessWidget {
  final DocumentSendViewModelProtocol viewModel;

  const DocumentSendView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      body: Container(
        decoration: CaveoGradients.gradientBlue,
        child: SafeArea(
          child: AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(),
                  SvgPicture.asset(Constants.icCaveoPath),
                  const Spacer(flex: 3),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SvgPicture.asset(Constants.icHandBagPath),
                        const SizedBox(height: 32),
                        Text(
                          l10n.helloSendDocumentLabel(viewModel.username),
                          style: ApplicationTypography.poppinsSemiBold(
                            24,
                            ApplicationColors.white,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          l10n.sendDocumentVerificationMessage,
                          style: ApplicationTypography.poppinsSemiBold(
                            16,
                            ApplicationColors.blueCircleAvatar,
                          ),
                        ),
                        const SizedBox(height: 80),
                        GradientButton(
                          onPressed: viewModel.didTapNewForm,
                          endColor: ApplicationColors.white,
                          startColor: ApplicationColors.white,
                          borderRadius: BorderRadius.circular(32),
                          child: _selectChildWidget(
                            label: l10n.sendDocumentStarNewFormLabel,
                            isLoading: viewModel.isLoadingNewForm,
                            textColor: ApplicationColors.baseBlue01,
                            color: ApplicationColors.baseBlue01.withAlpha(100),
                          ),
                        ),
                        const SizedBox(height: 20),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          child: _continueProgressForm(),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _selectChildWidget({
    required bool isLoading,
    required Color color,
    required String label,
    required Color textColor,
  }) {
    if (isLoading) {
      return FittedBox(
        child: SpinKitThreeBounce(size: 30, color: color),
      );
    }

    return Text(label, style: ApplicationTypography.poppinsSemiBold(18, textColor));
  }

  Widget _continueProgressForm() {
    if (!viewModel.showButton) return const SizedBox(height: 50);

    return InkWell(
      onTap: viewModel.didTapCurrentForm,
      child: Container(
        height: 50,
        width: double.maxFinite,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: ApplicationColors.greenMainButton01),
        ),
        child: Center(
          child: _selectChildWidget(
            textColor: ApplicationColors.white,
            isLoading: viewModel.isLoadingCurrentForm,
            color: ApplicationColors.greenMainButton01.withAlpha(100),
            label: Localize.instance.l10n.sendDocumentContinueFormLabel,
          ),
        ),
      ),
    );
  }
}
