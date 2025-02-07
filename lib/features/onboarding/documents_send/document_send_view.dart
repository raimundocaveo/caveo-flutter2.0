import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../shared/components/gradient_button.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';

abstract class DocumentSendViewModelProtocol with ChangeNotifier {
  bool get showButton;
  String get labelButton;
  String get message;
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
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomRight,
            colors: [
              AppColors.blue,
              AppColors.baseBlue03,
            ],
          ),
        ),
        child: SafeArea(
          child: AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              final textScale = MediaQuery.of(context).textScaleFactor;
              return Column(
                children: [
                  const SizedBox(height: 50),
                  SvgPicture.asset(Constants.icCaveoPath),
                  const SizedBox(height: 50),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SvgPicture.asset(Constants.icHandBagPath),
                          const SizedBox(height: 32),
                          Text(
                            l10n.helloSendDocumentLabel(viewModel.username),
                            style: AppFonts.golosTextSemiBold(
<<<<<<< HEAD
                              24,
                              AppColors.white,
                            ),
=======
                              24, 
                              AppColors.white,
                              ),
>>>>>>> 96fa0d84115f1f76a4dbc3c8bd9aac42af074fd4
                          ),
                          const SizedBox(height: 20),
                          Text(
                            viewModel.message,
                            textAlign: TextAlign.left,
                            style: AppFonts.golosTextSemiBold(
<<<<<<< HEAD
                              16,
                              AppColors.blueCircleAvatar,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            l10n.onboardingDescriptionFormStepsTitle,
                            textAlign: TextAlign.left,
                            style: AppFonts.golosTextSemiBold(
                              16,
                              AppColors.blueCircleAvatar,
                            ),
=======
                              16, 
                              AppColors.blueCircleAvatar,
                              ),
                          ),
                          const SizedBox(height: 20),
                        Text(
                          l10n.onboardingDescriptionFormStepsTitle,
                          textAlign: TextAlign.left,
                          style: AppFonts.golosTextSemiBold(
                            16,
                            AppColors.blueCircleAvatar,
>>>>>>> 96fa0d84115f1f76a4dbc3c8bd9aac42af074fd4
                          ),
                          const SizedBox(height: 20),
                          Text(
                            l10n.onboardingLetsGetItStartedTitle,
                            textAlign: TextAlign.left,
                            style: AppFonts.golosTextSemiBold(
                              16,
                              AppColors.green,
                            ),
                          ),
<<<<<<< HEAD
                          const SizedBox(height: 80),
                          GradientButton(
                            onPressed: viewModel.didTapNewForm,
                            height: textScale > 1 ? textScale * 90 : null,
                            endColor: ApplicationColors.white,
                            startColor: ApplicationColors.white,
                            innerPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 4),
                            borderRadius: BorderRadius.circular(32),
                            child: _selectChildWidget(
                              label: viewModel.labelButton,
                              isLoading: viewModel.isLoadingNewForm,
                              textColor: ApplicationColors.baseBlue01,
                              color:
                                  ApplicationColors.baseBlue01.withAlpha(100),
=======
                        ),
                          const SizedBox(height: 80),
                          SizedBox(
                            height: calculateButtonHeight(context, viewModel.labelButton, MediaQuery.of(context).size.width * 0.8),
                            child: GradientButton(
                              onPressed: viewModel.didTapNewForm,
                              sizeButtonHeight: calculateButtonHeight(context, viewModel.labelButton, MediaQuery.of(context).size.width * 0.8),
                              endColor: ApplicationColors.white,
                              startColor: ApplicationColors.white,
                              innerPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                              borderRadius: BorderRadius.circular(32),
                              child: _selectChildWidget(
                                label: viewModel.labelButton,
                                isLoading: viewModel.isLoadingNewForm,
                                textColor: ApplicationColors.baseBlue01,
                                color: ApplicationColors.baseBlue01.withAlpha(100),
                              ),
>>>>>>> 96fa0d84115f1f76a4dbc3c8bd9aac42af074fd4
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
                  ),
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

    return Text(label, style: AppFonts.golosTextSemiBold(18, textColor));
  }

  Widget _continueProgressForm() {
    if (!viewModel.showButton) return const SizedBox(height: 50);

    return InkWell(
      onTap: viewModel.didTapCurrentForm,
      child: Container(
<<<<<<< HEAD
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        width: double.infinity,
=======
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
>>>>>>> 96fa0d84115f1f76a4dbc3c8bd9aac42af074fd4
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

double calculateButtonHeight(BuildContext context, String text, double maxWidth) {
  final textStyle = AppFonts.golosTextSemiBold(18, ApplicationColors.baseBlue01);
  
  final textScaler = MediaQuery.of(context).textScaler;
  final adjustedFontSize = textStyle.fontSize! * textScaler.scale(1.0);

  final textSpan = TextSpan(text: text, style: textStyle.copyWith(fontSize: adjustedFontSize));
  final textPainter = TextPainter(
    text: textSpan,
    textDirection: TextDirection.ltr,
    maxLines: null,
  )..layout(maxWidth: maxWidth);

  final textHeight = textPainter.height;
  const paddingVertical = 16.0;

  return textHeight + paddingVertical;
}
