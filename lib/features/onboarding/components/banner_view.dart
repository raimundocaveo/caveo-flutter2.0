import 'package:flutter/material.dart';

import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../../support/utils/svg_viewer.dart';
import 'custom_painter_progress_indicator.dart';
import 'custom_painter_semi_circle.dart';
import 'highlighted_text.dart';
import 'rounded_button.dart';

class BannerView extends StatelessWidget {
  final String title;
  final String? iconPath;
  final bool hasArcProgress;
  final String description;
  final void Function()? onTapPreviousFormStep;
  final void Function() onTapNextGroupQuestion;

  const BannerView({
    super.key,
    this.hasArcProgress = false,
    this.iconPath,
    required this.title,
    required this.description,
    required this.onTapPreviousFormStep,
    required this.onTapNextGroupQuestion,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;
    const oneQuarterHeight = 4;

    return Container(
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
      child: Scaffold(
        backgroundColor: ApplicationColors.transparent,
        appBar: AppBar(
          backgroundColor: AppColors.transparent,
          leading: IconButton(
            onPressed: onTapPreviousFormStep,
            icon: const SvgViewer(assetPath: Constants.icAngleLeftPath),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  alignment: Alignment.topRight,
                  child: const SvgViewer(assetPath: Constants.icCaveoLogoPath),
                ),
                const SizedBox(height: 24),
                SvgViewer(assetPath: iconPath ?? Constants.icCompletedPath),
                const SizedBox(height: 20),
                Text(
                  title,
                  style: AppFonts.golosTextSemiBold(24, AppColors.white01),
                ),
                const SizedBox(height: 36),
                description.isEmpty
                    ? const SizedBox.shrink()
                    : HighlightedText(text: description),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Stack(
          children: [
            Visibility(
              visible: hasArcProgress,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: CustomPaint(
                  size: Size(
                    MediaQuery.of(context).size.width,
                    MediaQuery.of(context).size.height / oneQuarterHeight,
                  ),
                  painter: CustomPainterProgressIndicator(
                    progressPercentage: 1.5,
                    backgroundColor: AppColors.lightGreen,
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: CustomPaint(
                size: Size(
                  MediaQuery.of(context).size.width,
                  MediaQuery.of(context).size.height / oneQuarterHeight,
                ),
                painter: CustomPainterSemiCircle(),
              ),
            ),
            Positioned(
              left: 24,
              right: 24,
              bottom: 48,
              child: RoundedButton(
                label: l10n.formNextlabel,
                color: AppColors.green,
                onTap: onTapNextGroupQuestion,
                isDisabled: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
