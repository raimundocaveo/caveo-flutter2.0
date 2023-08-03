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
  final String message;
  final double? height;
  final double? svgHeight;
  final String? iconPath;
  final bool hasDeleteButton;
  final String? confirmButtonLabel;
  final String? cancelButtonLabel;
  final double buttonFontSize;
  final double descriptionFontSize;
  final double titleFontSize;

  final void Function()? onTapConfirmButton;
  final void Function() onTapCancelButton;

  const DefaultBottomSheet({
    super.key,
    this.height,
    this.iconPath,
    this.confirmButtonLabel,
    this.onTapConfirmButton,
    this.cancelButtonLabel,
    this.svgHeight,
    required this.buttonFontSize,
    required this.descriptionFontSize,
    required this.titleFontSize,
    required this.title,
    required this.message,
    required this.onTapCancelButton,
    required this.hasDeleteButton,
  });

  Widget _mainButton(Localization l10n) {
    if (hasDeleteButton) {
      return RoundedButton(
        label: confirmButtonLabel ?? l10n.deleteLabel,
        onPressed: onTapConfirmButton,
        flatTextColor: ApplicationColors.white,
        flatBorderColor: ApplicationColors.activeCancelButtonColor,
        flatColor: ApplicationColors.activeCancelButtonColor,
      );
    }
    if (onTapConfirmButton == null) return Container();

    return RoundedButton(
      onPressed: onTapConfirmButton,
      label: confirmButtonLabel ?? l10n.confirmInputTitle,
      flatColor: ApplicationColors.greenMainButton01,
    );
  }

  Widget get _selectIcon {
    if (iconPath == null) return const SizedBox.shrink();
    return SvgViewer(
      assetPath: iconPath ?? '',
    );
  }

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
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Spacer(),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: AppFonts.golosTextSemiBold(
                        titleFontSize,
                        AppColors.darkGrey,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        message,
                        textAlign: TextAlign.center,
                        style: AppFonts.golosTextRegular(
                          descriptionFontSize,
                          AppColors.lightGrey02,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _mainButton(l10n),
                    const SizedBox(height: 16),
                    InkWell(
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
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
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
}
