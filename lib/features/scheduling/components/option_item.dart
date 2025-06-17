import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../support/extensions/general_extensions.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/styles/application_colors.dart';

class OptionItem extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final String? resultLabel;
  final Widget? child;
  final double height;

  const OptionItem({
    super.key,
    required this.label,
    this.resultLabel,
    this.onTap,
    this.child,
    this.height = 50,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height,
        width: double.maxFinite,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: ApplicationColors.lightBlue,
        ),
        child: Row(
          children: [
            const SizedBox(width: 20),
            Expanded(
              flex: 5,
              child: Text(resultLabel.isNull() ? label : resultLabel ?? '',
                  style: Tokens.typography.paragraph01Regular
                      .copyWith(color: Tokens.colors.lightBackground.s500)),
            ),
            const Spacer(),
            child != null ? child! : _selectResultLabel(),
            const SizedBox(width: 16),
          ],
        ),
      ),
    );
  }

  Widget _selectResultLabel() {
    if (resultLabel == null) {
      return const Icon(
        Icons.arrow_forward_ios_rounded,
        size: 18,
      );
    }

    return const Icon(
      Icons.check_rounded,
      color: AppColors.green,
    );
  }
}
