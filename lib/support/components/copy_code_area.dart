import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import '../styles/application_colors.dart';
import '../styles/application_typography.dart';
import '../utils/localize.dart';

class CopyBarcodeArea extends StatelessWidget {
  final String billCode;
  final VoidCallback didTapCopyBillCode;

  const CopyBarcodeArea({
    super.key,
    required this.didTapCopyBillCode,
    required this.billCode,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DottedBorder(
      color: ApplicationColors.baseBlue01,
      dashPattern: const [8, 4],
      borderType: BorderType.RRect,
      radius: const Radius.circular(18),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(18)),
        child: Container(
          decoration: const BoxDecoration(
            color: ApplicationColors.lightBlue,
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
                        style: ApplicationTypography.poppinsSemiBold(14, ApplicationColors.baseBlue01),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.taxClipboardMessage,
                        style: ApplicationTypography.poppinsSemiBold(10, ApplicationColors.baseBlue01),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: didTapCopyBillCode,
                  icon: const Icon(
                    Icons.copy,
                    color: ApplicationColors.baseBlue01,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
