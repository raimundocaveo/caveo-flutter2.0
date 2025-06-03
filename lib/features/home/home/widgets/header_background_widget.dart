import 'dart:ui';
import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../menu/menu/menu_view.dart';

class HeaderBackgroundWidget extends StatelessWidget {
  final List<Widget> children;
  const HeaderBackgroundWidget({
    super.key,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 300),
      width: double.infinity,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                child: Container(
                    decoration: BoxDecoration(
                  gradient: RadialGradient(
                      center: Alignment.bottomCenter,
                      radius: 1.0,
                      colors: [
                        Tokens.colors.digitalBlue.s800.withOpacity(0.7),
                        Tokens.colors.darkBackground.s500,
                      ],
                      stops: const [0.01, 0.35],
                      transform: const HorizontalStretchTransform(3)),
                )),
              ),
            ),
          ),
          Column(children: children),
        ],
      ),
    );
  }
}
