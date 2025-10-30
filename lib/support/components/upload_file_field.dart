import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../utils/localize.dart';

class UploadFileField extends StatelessWidget {
  final double? height;
  final String? label;
  final bool isLoading;
  final bool hasSendFile;
  final VoidCallback onTap;

  const UploadFileField({
    super.key,
    this.label,
    this.height,
    required this.onTap,
    required this.isLoading,
    required this.hasSendFile,
  });

  String get _selectLabel {
    final l10n = Localize.instance.l10n;

    if (isLoading) return l10n.uploadFileAwaitLabel;

    if (hasSendFile) return l10n.uploadFileClickToChange;

    return l10n.uploadFileClickToInsert;
  }

  String get _fileSizeLabel {
    if (isLoading) return '';

    return Localize.instance.l10n.uploadFileMaxSize;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: _selectDottedBorderWidget(
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(18)),
          child: Container(
            height: height ?? 300,
            decoration: BoxDecoration(color: ApplicationColors.blue.withAlpha(25)),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _selectIconWidget(),
                  const SizedBox(height: 12),
                  Text(
                    _selectLabel,
                    style: AppFonts.golosTextSemiBold(14, AppColors.blue),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _fileSizeLabel,
                    style: AppFonts.golosTextRegular(14, AppColors.blue),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _selectDottedBorderWidget({required Widget child}) {
    if (hasSendFile) return child;

    return DottedBorder(
      // strokeWidth: 2,
      // dashPattern: const [8, 4],
      // borderType: BorderType.RRect,
      // color: ApplicationColors.blue,
      // radius: const Radius.circular(18),
      child: child,
    );
  }

  Widget _selectIconWidget() {
    if (isLoading) {
      return LoadingAnimationWidget.beat(
        size: 20,
        color: ApplicationColors.blue,
      );
    }

    if (hasSendFile) {
      return const Icon(
        FontAwesomeIcons.circleCheck,
        color: ApplicationColors.blue,
      );
    }

    return SvgPicture.asset(Constants.icCardPath);
  }
}
