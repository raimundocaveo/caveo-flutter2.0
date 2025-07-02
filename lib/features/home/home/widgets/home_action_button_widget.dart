import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';
import '../../../../support/utils/svg_viewer.dart';

class HomeActionButton extends StatelessWidget {
  const HomeActionButton({
    super.key,
    required this.label,
    required this.iconAssetPath,
    required this.onPressed,
    this.isVisible = true,
  });

  final String label;
  final String iconAssetPath;
  final VoidCallback onPressed;
  final bool isVisible;

  @override
  Widget build(BuildContext context) {
    if (!isVisible) return const SizedBox.shrink();

    return GestureDetector(
      onTap: onPressed,
      child: SizedBox(
        width: 74,
        child: Column(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: Tokens.colors.neutral.s100,
                borderRadius: BorderRadius.circular(Tokens.borderRadius.r20),
              ),
              child: Center(
                child: SvgViewer(
                  assetPath: iconAssetPath,
                  width: Tokens.spacing.s24,
                  height: Tokens.spacing.s24,
                ),
              ),
            ),
            SizedBox(height: Tokens.spacing.s12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: Tokens.typography.paragraph02Regular.copyWith(
                color: Tokens.colors.neutral.s800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
