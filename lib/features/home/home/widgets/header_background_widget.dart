import 'dart:ui';
import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../menu/menu/menu_view.dart';

class BulbTopClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, size.height * 0.6); // ponto inicial esquerda, 60% da altura
    path.quadraticBezierTo(
      size.width / 2, 0, // controle no centro superior
      size.width, size.height * 0.6, // ponto final direita, 60% da altura
    );
    path.lineTo(size.width, size.height); // desce até o canto inferior direito
    path.lineTo(0, size.height); // linha até canto inferior esquerdo
    path.close(); // fecha o caminho
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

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
      decoration: BoxDecoration(
        gradient: RadialGradient(
            center: Alignment.bottomCenter,
            radius: 1.0,
            colors: [
              Tokens.colors.digitalBlue.s500.withOpacity(0.15),
              const Color(0x00004A59),
            ],
            stops: const [0.1, 0.60],
            transform: const HorizontalStretchTransform(1.5)),
      ),
      child: Stack(
        children: [
          Column(children: children),
        ],
      ),
    );
  }
}
