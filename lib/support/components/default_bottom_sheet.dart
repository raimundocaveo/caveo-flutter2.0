import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../shared/components/rounded_button.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../styles/application_colors.dart';
import '../utils/localize.dart';
import '../utils/svg_viewer.dart';
import 'custom_painter/rounded_bottom_path.dart';

class DefaultBottomSheet extends StatelessWidget {
  final String title;
  final String? message;
  final double? height;
  final double? svgHeight;
  final String? iconPath;
  final bool hasDeleteButton;
  final String? confirmButtonLabel;
  final String? cancelButtonLabel;
  final double buttonFontSize;
  final double descriptionFontSize;
  final double titleFontSize;
  final double actionSpacingTop;
  final double actionSpacingBottom;
  final Color? confirmButtonColor;

  final void Function()? onTapConfirmButton;
  final void Function()? onTapCancelButton;

  const DefaultBottomSheet({
    super.key,
    this.height,
    this.message,
    this.iconPath,
    this.confirmButtonLabel,
    this.onTapConfirmButton,
    this.cancelButtonLabel,
    this.onTapCancelButton,
    this.svgHeight,
    this.confirmButtonColor,
    required this.buttonFontSize,
    required this.descriptionFontSize,
    required this.titleFontSize,
    required this.title,
    required this.hasDeleteButton,
    required this.actionSpacingTop,
    required this.actionSpacingBottom,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(16),
        topRight: Radius.circular(16),
      ),
      child: SingleChildScrollView(
        child: Container(
          height: height ?? 550,
          color: ApplicationColors.lightGrey03,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              _selectIconWidget(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Spacer(),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: AppFonts.golosTextRegular(
                        titleFontSize,
                        AppColors.darkGrey,
                      ),
                    ),
                    _messageText,
                    SizedBox(height: actionSpacingTop),
                    _mainButton(l10n),
                    _cancelButton(l10n),
                    SizedBox(height: 24 + actionSpacingBottom),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget get _messageText {
    if (message == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 16, left: 24, right: 24),
      child: Text(
        message ?? '',
        textAlign: TextAlign.center,
        style: AppFonts.golosTextRegular(
          descriptionFontSize,
          AppColors.lightGrey02,
        ),
      ),
    );
  }

  Widget _mainButton(Localization l10n) {
    if (onTapConfirmButton == null) return Container();

    if (hasDeleteButton) {
      return Padding(
        padding: const EdgeInsets.only(top: 16),
        child: RoundedButton(
          label: confirmButtonLabel ?? l10n.deleteLabel,
          onPressed: onTapConfirmButton,
          flatTextColor: ApplicationColors.white,
          flatBorderColor: ApplicationColors.activeCancelButtonColor,
          flatColor: ApplicationColors.activeCancelButtonColor,
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: RoundedButton(
        onPressed: onTapConfirmButton,
        label: confirmButtonLabel ?? l10n.confirmInputTitle,
        flatColor: confirmButtonColor ?? ApplicationColors.greenMainButton01,
      ),
    );
  }

  Widget _cancelButton(Localization l10n) {
    if (onTapCancelButton == null) return Container();

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: InkWell(
        onTap: onTapCancelButton,
        child: SizedBox(
          height: 52,
          child: Center(
            child: Text(
              cancelButtonLabel ?? l10n.cancelInputTitle,
              style: AppFonts.golosTextSemiBold(
                buttonFontSize,
                AppColors.lightGrey01,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _selectIconWidget() {
    if (iconPath == null) return const SizedBox.shrink();

    return ClipPath(
      clipper: RoundedBottomPath(),
      child: Container(
        height: svgHeight,
        width: double.maxFinite,
        color: ApplicationColors.white,
        child: Padding(
          padding: const EdgeInsets.all(26),
          child: _selectIcon,
        ),
      ),
    );
  }

  Widget get _selectIcon {
    if (iconPath == null) return const SizedBox.shrink();
    return SvgViewer(
      assetPath: iconPath ?? '',
    );
  }
}
