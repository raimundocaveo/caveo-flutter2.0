import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../utils/constants.dart';
import '../utils/localize.dart';
import '../utils/svg_viewer.dart';

class CopyBarcodeArea extends StatelessWidget {
  final bool isEnabled;
  final String billCode;
  final VoidCallback didTapCopyBillCode;

  const CopyBarcodeArea({
    super.key,
    required this.isEnabled,
    required this.didTapCopyBillCode,
    required this.billCode,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return InkWell(
      onTap: isEnabled ? didTapCopyBillCode : null,
      child: DottedBorder(
        color: isEnabled ? AppColors.baseBlue01 : AppColors.transparent,
        dashPattern: const [8, 4],
        borderType: BorderType.RRect,
        radius: const Radius.circular(8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Container(
            decoration: BoxDecoration(
              color: isEnabled ? AppColors.lightblue01 : AppColors.whiteGrey,
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          billCode,
                          style: AppFonts.golosTextMedium(14, isEnabled ? AppColors.blue01 : AppColors.lightGrey),
                        ),
                        const SizedBox(height: 8),
                        isEnabled
                            ? Text(
                                l10n.taxClipboardMessage,
                                style: AppFonts.golosTextMedium(8, AppColors.blue01),
                              )
                            : const SizedBox.shrink(),
                      ],
                    ),
                  ),
                  isEnabled
                      ? const SvgViewer(
                          assetPath: Constants.icCopyCodePath,
                        )
                      : const SizedBox.shrink()
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
