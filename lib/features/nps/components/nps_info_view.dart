import 'package:flutter/material.dart';

import '../../../support/components/custom_painter/rounded_bottom_path.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';
import 'request_button.dart';

class NpsInfoView extends StatelessWidget {
  final VoidCallback didTapAccept;
  final VoidCallback didTapRefuse;
  final bool isLoading;

  const NpsInfoView({
    super.key,
    required this.didTapAccept,
    required this.didTapRefuse,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipPath(
          clipper: RoundedBottomPath(),
          child: Container(
            height: 304,
            color: AppColors.white,
            padding: const EdgeInsets.all(16),
            child: const SvgViewer(assetPath: Constants.imgEvaluatePath),
          ),
        ),
        const SizedBox(height: 32),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.npsInfoEvaluateTitleLabel,
                style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey01),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.npsInfoDescriptionLabel,
                style: AppFonts.golosTextRegular(15, AppColors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: didTapAccept,
                style: FilledButton.styleFrom(
                  fixedSize: const Size.fromHeight(48),
                  backgroundColor: AppColors.green,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                ),
                child: Text(
                  l10n.npsInfoEvaluateInputTitle,
                  style: AppFonts.golosTextSemiBold(16, AppColors.white),
                ),
              ),
              const SizedBox(height: 16),
              RequestButton(
                label: l10n.alertNpsRefuseEvaluateInputTitle,
                onPressed: didTapRefuse,
                isLoading: isLoading,
                backgroundColor: AppColors.white,
                foregroundColor: AppColors.lightGrey01,
              ),
              const SizedBox(height: 24),
            ],
          ),
        )
      ],
    );
  }
}
