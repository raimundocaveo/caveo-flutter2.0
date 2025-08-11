import 'package:flutter/material.dart';
import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/gradient_background/gradient_background.dart';

class HeaderBackgroundWidget extends StatelessWidget {
  final List<Widget> children;
  final AlignmentGeometry alignment;
  const HeaderBackgroundWidget({
    super.key,
    required this.children,
    this.alignment = Alignment.topLeft,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Tokens.colors.darkBackground.s500,
      ),
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height * 0.3,
      ),
      width: double.infinity,
      child: GradientBackground(
        child: Stack(
          alignment: alignment,
          children: [
            Column(children: children),
          ],
        ),
      ),
    );
  }
}
