import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/gradient_background/gradient_background.dart';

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
  final AlignmentGeometry alignment;
  final CrossAxisAlignment crossAxisAlignment;

  const HeaderBackgroundWidget({
    super.key,
    required this.children,
    this.alignment = Alignment.topLeft,
    this.crossAxisAlignment = CrossAxisAlignment.center,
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
            Column(
              crossAxisAlignment: crossAxisAlignment,
              children: children,
            ),
          ],
        ),
      ),
    );
  }
}
