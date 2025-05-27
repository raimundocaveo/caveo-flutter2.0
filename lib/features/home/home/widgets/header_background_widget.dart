import 'dart:ui';
import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';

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
            child: Transform.scale(
              scaleX: 2.0, // estica o gradiente horizontalmente
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 60, sigmaY: 0),
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: RadialGradient(
                        center: Alignment(0, -0.8),
                        radius: 1.2,
                        colors: [
                          Color(0xFF0A2540), // azul escuro centro
                          Color(0xFF0A2540), // azul médio
                          Color(0xFF005B63), // azul esverdeado
                        ],
                        stops: [0.0, 0.6, 1.0],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Column(children: children),
        ],
      ),
    );
  }
}
