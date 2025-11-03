import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../support/utils/svg_viewer.dart';

class PersonTypeButton extends StatelessWidget {
  final String label;
  final String groupLabel;
  final String iconPath;
  final VoidCallback onTap;

  const PersonTypeButton({
    super.key,
    required this.label,
    required this.iconPath,
    required this.onTap,
    required this.groupLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Container(
        height: Tokens.spacing.s72,
        decoration: BoxDecoration(
          color: label != groupLabel
              ? Tokens.colors.lightBackground.s100
              : Tokens.colors.brand.s700.withAlpha(25), // 0.1 * 255 = 25.5
          border: Border.all(color: _selectColor()),
          borderRadius:
              BorderRadius.all(Radius.circular(Tokens.borderRadius.r12)),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: Tokens.spacing.s12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: SvgViewer(
                    assetPath: iconPath,
                    color: _selectColor(),
                  ),
                ),
                SizedBox(height: Tokens.spacing.s4),
                Text(
                  label,
                  style: Tokens.typography.paragraph01Regular.copyWith(
                    color: label != groupLabel
                        ? Tokens.colors.lightBackground.s700
                        : Tokens.colors.brand.s700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _selectColor() {
    return label != groupLabel
        ? Tokens.colors.lightBackground.s700
        : Tokens.colors.brand.s700;
  }
}
